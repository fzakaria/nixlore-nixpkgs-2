From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transfer-sh: init at 1.6.0
Date: Mon, 26 Jun 2023 13:27:45 +0000
Message-ID: <239916.rc1242194270@nixpkgs.nixlore.dev>
In-Reply-To: <239916.patch.d0709aa45ff8@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev> <239916.patch.d0709aa45ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916#discussion_r1242194270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/transfer-sh/default.nix b/pkgs/servers/transfer-sh/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildGoModule rec {
> +  pname = "transfer-sh";
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "dutchcoders";
> +    repo = "transfer.sh";

```suggestion
    owner = "dutchcoders";
    repo = "transfer.sh";
    rev = "v${version}";
```
