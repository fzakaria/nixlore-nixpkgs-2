From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs/development: switch to fetchFromGitHub part 1
Date: Sat, 30 Oct 2021 16:56:15 +0000
Message-ID: <143835.rc739675994@nixpkgs.nixlore.dev>
In-Reply-To: <143835.patch.84f7edfb5207@nixpkgs.nixlore.dev>
References: <143835@nixpkgs.nixlore.dev> <143835.patch.84f7edfb5207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143835#discussion_r739675994
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside/default.nix b/pkgs/development/python-modules/pyside/default.nix
> @@ -1,14 +1,15 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/PySide/PySide/archive/${version}.tar.gz";
> -    sha256 = "90f2d736e2192ac69e5a2ac798fce2b5f7bf179269daa2ec262986d488c3b0f7";
> +  src = fetchFromGitHub {
> +    owner = "PySide";
> +    repo = "PySide";
> +    rev = version;
> +    sha256 = "sha256-1s62HJriWWEik0maLqQP1EQeYzrQ6icYPRaYqShqGj0=";

```
error: hash mismatch in fixed-output derivation '/nix/store/qbhnd734l5a24a7kpqqn2r6k3l5nj0hr-source.drv':
         specified: sha256-1s62HJriWWEik0maLqQP1EQeYzrQ6icYPRaYqShqGj0=
            got:    sha256-14XbihJRMk9WaeK6NUBV/4OMFZF8EBIJgEJEaCU8Ecg=
```
