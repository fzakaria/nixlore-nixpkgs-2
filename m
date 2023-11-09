From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Thu, 09 Nov 2023 15:31:52 +0000
Message-ID: <256324.rc1388178266@nixpkgs.nixlore.dev>
In-Reply-To: <256324.rc1387012952@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev> <256324.rc1387012952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1388178266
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

None at all! Let me know what's involved in making that happen :)

I'd also appreciate feedback on it, especially given that I plan to do something similar to help out on the Apple SDK side of Nixpkgs. (I have #229210 which hasn't gotten much of my attention recently.)
