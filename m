From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bespokesynth: 1.0 -> 1.1.0. Fixing issues with file loading
Date: Fri, 05 Nov 2021 10:00:26 +0000
Message-ID: <144708.rc743526764@nixpkgs.nixlore.dev>
In-Reply-To: <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev> <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708#discussion_r743526764
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -50,64 +29,57 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "bespokesynth";
> -  version = "1.0.0";
> +  version = "1.0.0-4a74e80";

https://nixos.org/manual/nixpkgs/stable/#sec-package-naming

> - If a package is not a release but a commit from a repository, then the version part of the name *must* be the date of that (fetched) commit. The date *must* be in `"YYYY-MM-DD"` format. Also append `"unstable"` to the name - e.g., `"pkgname-unstable-2014-09-23"`.

```suggestion
  version = "unstable-2021-11-03";
```

\+ change commit & PR titles accordingly.
