From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Thu, 09 Nov 2023 15:33:24 +0000
Message-ID: <256324.rc1388180298@nixpkgs.nixlore.dev>
In-Reply-To: <256324.rc1387012952@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev> <256324.rc1387012952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1388180298
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -68,16 +68,45 @@ All new projects should use the CUDA redistributables available in [`cudaPackage
> [...]
> +2. Make a note of the new version of CUDA available.
> +3. Run
> 
> -    ```bash
> -    nix run github:ConnorBaker/cuda-redist-find-features -- <path to manifest>
> -    ```
> +   ```bash
> +   nix run github:connorbaker/cuda-redist-find-features -- \

Added an item under future work to track the move
