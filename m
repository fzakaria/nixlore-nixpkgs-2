From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sun, 28 Jan 2024 13:07:23 +0000
Message-ID: <260745.rc1468852892@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1462526571@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1462526571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1468852892
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6178,6 +6178,7 @@ with pkgs;
>  
>    onnxruntime = callPackage ../development/libraries/onnxruntime {
>      inherit (darwin.apple_sdk.frameworks) Foundation;
> +    inherit (pkgs.config) cudaSupport;

Thank you, fixed
