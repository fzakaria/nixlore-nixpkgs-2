From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tea: init at 0.7.0
Date: Sat, 13 Mar 2021 21:32:20 +0000
Message-ID: <116239.rc593803975@nixpkgs.nixlore.dev>
In-Reply-To: <116239.patch.6c61c8cad25a@nixpkgs.nixlore.dev>
References: <116239@nixpkgs.nixlore.dev> <116239.patch.6c61c8cad25a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116239#discussion_r593803975
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tea/default.nix b/pkgs/tools/misc/tea/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "tea";
> +  version = "v0.7.0";
> +
> +  src = fetchgit {
> +    url = "https://gitea.com/gitea/tea";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
