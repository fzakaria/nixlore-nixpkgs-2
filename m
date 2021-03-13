From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3-openvino: init at 2021.2
Date: Sat, 13 Mar 2021 01:00:05 +0000
Message-ID: <116114.rc593532441@nixpkgs.nixlore.dev>
In-Reply-To: <116114.rc593509790@nixpkgs.nixlore.dev>
References: <116114@nixpkgs.nixlore.dev> <116114.rc593509790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116114#discussion_r593532441
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvino/default.nix b/pkgs/development/libraries/openvino/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +      This toolkit allows developers to deploy pre-trained deep learning models through a high-level C++ Inference Engine API integrated with application logic.
> +
> +      This open source version includes several components: namely Model Optimizer, nGraph and Inference Engine, as well as CPU, GPU, MYRIAD, multi device and heterogeneous plugins to accelerate deep learning inferencing on Intel® CPUs and Intel® Processor Graphics. It supports pre-trained models from the Open Model Zoo, along with 100+ open source and public models in popular formats such as Caffe*, TensorFlow*, MXNet* and ONNX*.
> +    '';
> +    homepage = "http://gdcm.sourceforge.net/";
> +    license = with licenses; [ asl20 ];
> +    maintainers = with maintainers; [ tfmoraes ];
> +    platforms = platforms.all;

It's building:

3 packages built:
openvino python38Packages.openvino python39Packages.openvino
