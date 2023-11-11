From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sat, 11 Nov 2023 05:11:01 +0000
Message-ID: <260745.c1806691399@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#issuecomment-1806691399
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>My understanding is that the onnxruntime-gpu in Pypi supports both CUDA and ROCm. Do we want to follow that, or have onnxruntime-cuda and onnxruntime-rocm packages? This PR only deals with CUDA, which seems to be the much more popular variant.

If it's trivial enough to add, it would definitely be nice if you could add a ``onnxruntime-rocm`` variant, and change ``onnxruntime-gpu`` to ``onnxruntime-cuda``.
