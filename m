From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] levuaska-gtk-theme: init at 1.0
Date: Wed, 02 Feb 2022 12:49:31 +0000
Message-ID: <157654.rc797571214@nixpkgs.nixlore.dev>
In-Reply-To: <157654.patch.f2c677b026ab@nixpkgs.nixlore.dev>
References: <157654@nixpkgs.nixlore.dev> <157654.patch.f2c677b026ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157654#discussion_r797571214
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/levuaska-gtk-theme/default.nix b/pkgs/data/themes/levuaska-gtk-theme/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, gtk_engines }:
> +
> +stdenv.mkDerivation {
> +  version = "2021-1-31";

```suggestion
  version = "unstable-2021-01-31";
```
Since there are no releases/tags, this should be used instead, according to https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in **"YYYY-MM-DD"** format. Also append **"unstable"** to the name - e.g., **"pkgname-unstable-2014-09-23"**.
