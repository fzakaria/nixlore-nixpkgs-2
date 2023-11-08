From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Wed, 08 Nov 2023 19:07:09 +0000
Message-ID: <256324.rc1387082158@nixpkgs.nixlore.dev>
In-Reply-To: <256324.rc1387012952@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev> <256324.rc1387012952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1387082158
X-GitHub-Login: SomeoneSerge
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

Yes, that was the idea. Originally, @ConnorBaker had implemented the tool in-tree in nixpkgs, but then it seemed like a good idea to move it out for faster/more flexible development

No reason not to move it to nix-community already is there, @ConnorBaker?
