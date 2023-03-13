From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedtest-go: init at 1.5.2
Date: Mon, 13 Mar 2023 21:54:47 +0000
Message-ID: <221073.rc1134655135@nixpkgs.nixlore.dev>
In-Reply-To: <221073.patch.8d32fec9ccac@nixpkgs.nixlore.dev>
References: <221073@nixpkgs.nixlore.dev> <221073.patch.8d32fec9ccac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221073#discussion_r1134655135
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/speedtest-go/default.nix b/pkgs/tools/networking/speedtest-go/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildGoModule rec {
> +  pname = "speedtest-go";
> +  version = "1.5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "showwin";
> +    repo = pname;
> +    rev = "v${version}";

Help to avoid branch/tag confusion.

```suggestion
    rev = "refs/tags/v${version}";
```
