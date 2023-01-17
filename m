From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Tue, 17 Jan 2023 17:09:18 +0000
Message-ID: <206995.rc1072492479@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1072447947@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1072447947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1072492479
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hip/default.nix b/pkgs/development/compilers/hip/default.nix
> @@ -160,10 +160,26 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
> +      "803"
> +      "900"
> +      "906"
> +      "908"
> +      "90a"
> +      "1010"
> +      "1012"
> +      "1030"

That link points to a fixed commit from a month ago and it seems to have been removed from the repo now.
Searching the docs, there’s at least some parts that already support gfx1100 and gfx1102 https://docs.amd.com/bundle/ROCm-Release-Notes-v5.4/page/ROCm_Math_and_Communication_Libraries.html

Anyway, nothing that blocks this PR.
