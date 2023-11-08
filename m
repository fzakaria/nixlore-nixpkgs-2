From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Wed, 08 Nov 2023 18:01:39 +0000
Message-ID: <256324.rc1387012952@nixpkgs.nixlore.dev>
In-Reply-To: <256324.patch.bfaefd0873a9@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev> <256324.patch.bfaefd0873a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1387012952
X-GitHub-Login: jonringer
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

Not a blocker for this PR, but it would be nice for this to eventually reside under NixOS or nix-community organization. In case a person becomes unavailable for a period of time, we have ways to still correct issues in the long term.

Maybe a follow-up task post PR @Mic92 @zimbatm @NixOS/cuda-maintainers  for thoughts about long-term cuda supoport within Nixpkgs (I know nvidia isn't the most OSS friendly, but there's a lot of compelling ML and enterprise use cases for CUDA).
