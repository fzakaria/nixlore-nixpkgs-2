From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Tue, 20 Jul 2021 11:58:25 +0000
Message-ID: <126411.rc673056325@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r673056325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curio/default.nix b/pkgs/development/python-modules/curio/default.nix
> @@ -10,27 +10,13 @@
> [...]
> -    sha256 = "57edce81c837f3c2cf42fbb346dee26e537d1659e6605269fb13bd179e068744";
> +    sha256 = "045wwg16qadsalhicbv21p14sj8i4w0l57639j7dmdqbb4p2225g";
>    };
>  
> -  patches = [
> -    # Fix the flaky test due to slow moving time on Apple Silicon chips.
> -    # Remove when https://github.com/dabeaz/curio/pull/339 is in the next release.
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
