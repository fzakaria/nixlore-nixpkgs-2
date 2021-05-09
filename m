From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedbackd: unstable-2021-01-25 -> 0.0.0+git20210426
Date: Sun, 09 May 2021 17:27:17 +0000
Message-ID: <122360.rc628919727@nixpkgs.nixlore.dev>
In-Reply-To: <122360.patch.67741a72494b@nixpkgs.nixlore.dev>
References: <122360@nixpkgs.nixlore.dev> <122360.patch.67741a72494b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122360#discussion_r628919727
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -1,46 +1,63 @@
> [...]
> +, dbus
>  }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "feedbackd-unstable";
> -  version = "2021-01-25";
> +  pname = "feedbackd";
> +  version = "0.0.0+git20210426";

I know other distros do this, but it breaks nixpkgs rules.
from the manual's [package naming secition](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming):
```
 If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23". 
```
I'm still learning about nixpkgs conventions, however, so maybe its okay.
