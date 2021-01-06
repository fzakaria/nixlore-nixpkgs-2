From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 06 Jan 2021 12:49:07 +0000
Message-ID: <108562.rc552576383@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.76bcbfce4673@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.76bcbfce4673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r552576383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/general/default.nix b/pkgs/development/octave-modules/general/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://octave.sourceforge.io/download.php?package=${pname}-${version}.tar.gz";
> +    sha256 = "0jmvczssqz1aa665v9h8k9cchb7mg3n9af6b5kh9b2qcjl4r9l7v";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgconfig

```suggestion
    pkg-config
```
