From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Fri, 12 Jan 2024 16:27:45 +0000
Message-ID: <260745.rc1450674659@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1449195665@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1449195665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1450674659
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -19,10 +19,17 @@
>  , gtest
>  , protobuf3_21
>  , pythonSupport ? true
> +, cudaSupport

I thought it was `enableCuda ? config.cudaSupport`
