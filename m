From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 09 Jan 2021 14:09:10 +0000
Message-ID: <108562.rc554431357@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.64bacd1be6e9@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.64bacd1be6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r554431357
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -0,0 +1,58 @@
> +# This file contains the GNU Octave add-on packages set.
> +# Each attribute is an Octave library.
> +# Expressions for the Octave libraries are supposed to be in `pkgs/development/octave-modules/<name>/default.nix`.
> +
> +{ pkgs

```suggestion
# Like python-packages.nix, top-level packages are not in the scope of the `callPackage` 
# used for packages here, so when we do need packages from outside, we can inherit them
# from `pkgs`. 
{ pkgs
```
