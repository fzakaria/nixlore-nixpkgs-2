From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Submit/3dslicer binary
Date: Sun, 16 Aug 2020 02:28:02 +0000
Message-ID: <95514.rc471055589@nixpkgs.nixlore.dev>
In-Reply-To: <95514.patch.283235014fa6@nixpkgs.nixlore.dev>
References: <95514@nixpkgs.nixlore.dev> <95514.patch.283235014fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95514#discussion_r471055589
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/3dslicer-binary/default.nix b/pkgs/applications/misc/3dslicer-binary/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    url = http://slicer.kitware.com/midas3/download?bitstream=1023242;
> +    sha256 = "1x92120v055qjs6yapjjpcp9wp4ajd9qpgdzgqbnk1j2c8nl5c31";
> +  };
> +
> +  libPath = stdenv.lib.makeLibraryPath (
> +    [
> +      pkgs.stdenv.cc.cc
> +      pkgs.pkgs.xorg.libX11

please remove pkgs usage
```suggestion
      stdenv.cc.cc
      xorg.libX11
```
