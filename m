From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Thu, 06 Apr 2023 08:03:07 +0000
Message-ID: <219815.rc1159426376@nixpkgs.nixlore.dev>
In-Reply-To: <219815.rc1153376830@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.rc1153376830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1159426376
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +    ++ lib.optionals cudaSupport [ cuda-native-redist ];
> +
> +
> +  buildInputs = [ torch torchvision ] ++ lib.optionals cudaSupport [ cuda-redist ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  checkInputs = [ lmdb onnx onnxruntime scipy pyturbojpeg tifffile ];

Done
