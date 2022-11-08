From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] wxGTK30-gtk2: migrate most packages to wxGTK{32,30-gtk3}
Date: Tue, 08 Nov 2022 23:42:59 +0000
Message-ID: <198552.rc1017229883@nixpkgs.nixlore.dev>
In-Reply-To: <198552.patch.e0e6444e5058@nixpkgs.nixlore.dev>
References: <198552@nixpkgs.nixlore.dev> <198552.patch.e0e6444e5058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198552#discussion_r1017229883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/boinc/default.nix b/pkgs/applications/science/misc/boinc/default.nix
> @@ -45,11 +81,7 @@ stdenv.mkDerivation rec {
> [...]
>      homepage = "https://boinc.berkeley.edu/";
>      license = licenses.lgpl2Plus;
> -    platforms = platforms.linux;  # arbitrary choice
> -    # checking for gcc options needed to detect all undeclared functions... cannot detect
> -    # configure: error: in `/build/boinc-7.18.1-src':
> -    # configure: error: cannot make gcc report undeclared builtins
> -    broken = stdenv.isAarch64;
> +    platforms = platforms.linux; # arbitrary choice

```suggestion
    platforms = platforms.linux;
```
