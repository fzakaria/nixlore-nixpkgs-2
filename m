From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sat, 13 Jan 2024 03:31:40 +0000
Message-ID: <260745.rc1451153597@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1449208545@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1449208545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1451153597
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -19,10 +19,17 @@
>  , gtest
>  , protobuf3_21
>  , pythonSupport ? true
> +, cudaSupport
> +, cudaPackages
> +, cudaCapabilities ? cudaPackages.cudaFlags.cudaCapabilities

Is the over-engineered thing I asked about even possible?
