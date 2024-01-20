From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sat, 20 Jan 2024 11:05:19 +0000
Message-ID: <260745.rc1460374438@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1449195665@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1449195665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1460374438
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -19,10 +19,17 @@
>  , gtest
>  , protobuf3_21
>  , pythonSupport ? true
> +, cudaSupport

Grepping the repo I see instances of both, with about half-half split. The docs https://github.com/NixOS/nixpkgs/blob/0bccbcf89c54df9910e672249955926dd1f16209/doc/languages-frameworks/cuda.section.md?plain=1#L15-L19 recommend `cudaSupport ? config.cudaSupport`, so that's what I used.
