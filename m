From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-linter: fix build
Date: Tue, 12 Jan 2021 07:43:48 +0000
Message-ID: <109081.rc555568010@nixpkgs.nixlore.dev>
In-Reply-To: <109081.patch.0ef1da237eeb@nixpkgs.nixlore.dev>
References: <109081@nixpkgs.nixlore.dev> <109081.patch.0ef1da237eeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109081#discussion_r555568010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/nix-linter/default.nix b/pkgs/development/tools/analysis/nix-linter/default.nix
> @@ -40,8 +40,8 @@ mkDerivation rec {
>    patches = [
>      # raise upper bound on hnix https://github.com/Synthetica9/nix-linter/pull/46
>      (fetchpatch {
> -      url = "https://github.com/Synthetica9/nix-linter/commit/b406024e525977b3c69d78d6a94a683e2ded121f.patch";
> -      sha256 = "0viwbprslcmy70bxy3v27did79nqhlc0jcx4kp0lycswaccvnp1j";
> +      url = "https://patch-diff.githubusercontent.com/raw/Synthetica9/nix-linter/pull/46.patch";

Please fetch the commits instead of the PR.
