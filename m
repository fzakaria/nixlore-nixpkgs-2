From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmctl: fix version encoded inside binary
Date: Wed, 03 Aug 2022 12:35:43 +0000
Message-ID: <184978.rc936609204@nixpkgs.nixlore.dev>
In-Reply-To: <184978.patch.2c2366f68134@nixpkgs.nixlore.dev>
References: <184978@nixpkgs.nixlore.dev> <184978.patch.2c2366f68134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184978#discussion_r936609204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/default.nix b/pkgs/applications/networking/cluster/cmctl/default.nix
> @@ -1,14 +1,19 @@
> [...]
> +
> +in buildGoModule rec {
> +  pname = "cmctl";
> +  inherit version;
> +  inherit rev;
>  
>    src = fetchFromGitHub {
> +    inherit rev;

```suggestion
```
