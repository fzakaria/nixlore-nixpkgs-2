From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn: init cudnn_8_3 at 8.3.0
Date: Thu, 17 Feb 2022 08:25:46 +0000
Message-ID: <158218.c1042689188@nixpkgs.nixlore.dev>
In-Reply-To: <158218@nixpkgs.nixlore.dev>
References: <158218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158218#issuecomment-1042689188
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I just force-pushed a new approach in https://github.com/NixOS/nixpkgs/commit/128dee6757dfab78304f42396b727c8fee11ffd1 which keeps all of the existing cuDNN versions and adds 8.3 along with the existing 8.1.

nixpkgs-review was giving me some problems but I've successfully `nix-build`ed each of the following:
* cudnn_7_4_cudatoolkit_10_0
* cudnn_7_6_cudatoolkit_10_1
* cudnn_7_6_cudatoolkit_10_2
* cudnn_8_1_cudatoolkit_11
* cudnn_8_1_cudatoolkit_11_0
* cudnn_8_1_cudatoolkit_11_1
* cudnn_8_1_cudatoolkit_11_3
* cudnn_8_3_cudatoolkit_11_0
* cudnn_8_3_cudatoolkit_11_1
* cudnn_8_3_cudatoolkit_11_2
* cudnn_8_3_cudatoolkit_11_3
* katagoWithCuda
* python310Packages.cupy
* python39Packages.cupy
* python39Packages.tensorflowWithCuda 
* python310Packages.jaxlibWithCuda 
* python39Packages.jaxlibWithCuda

which is everything that this PR touches according to nixpkgs-review.
