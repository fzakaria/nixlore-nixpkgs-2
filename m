From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbc: init at 1.09.0 & 1.06-darwin-wip20160505
Date: Wed, 03 Aug 2022 22:58:09 +0000
Message-ID: <178442.rc937202083@nixpkgs.nixlore.dev>
In-Reply-To: <178442.patch.10e296561615@nixpkgs.nixlore.dev>
References: <178442@nixpkgs.nixlore.dev> <178442.patch.10e296561615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178442#discussion_r937202083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fbc/mac-bin.nix b/pkgs/development/compilers/fbc/mac-bin.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "fbc-mac-bin";
> +  version = "1.06-darwin-wip20160505";
> +
> +  src = fetchzip {
> +    url = "http://tmc.castleparadox.com/temp/fbc-${version}.tar.bz2";

```suggestion
    url = "https://tmc.castleparadox.com/temp/fbc-${version}.tar.bz2";
```
