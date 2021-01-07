From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 07 Jan 2021 05:20:07 +0000
Message-ID: <108562.rc553114554@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.77fdefa2a8a5@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.77fdefa2a8a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553114554
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/linear-algebra/default.nix b/pkgs/development/octave-modules/linear-algebra/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +, octave
> +}:
> +
> +buildOctaveLibrary rec {
> +  pname = "linear-algebra";
> +  version = "2.2.3";
> +
> +  src = builtins.fetchurl {

```suggestion
  src = fetchurl {
```
