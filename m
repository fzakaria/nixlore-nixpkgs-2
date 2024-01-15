From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Mon, 15 Jan 2024 09:38:02 +0000
Message-ID: <260745.c1891700041@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#issuecomment-1891700041
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies @Cryolitia , end of the year was busy and haven't had time to work on this.

> > My understanding is that the onnxruntime-gpu in Pypi supports both CUDA and ROCm. Do we want to follow that, or have onnxruntime-cuda and onnxruntime-rocm packages? This PR only deals with CUDA, which seems to be the much more popular variant.
> 
> If it's trivial enough to add, it would definitely be nice if you could add a `onnxruntime-rocm` variant, and change `onnxruntime-gpu` to `onnxruntime-cuda`.

I agree that I would be nice, but personally I'd prefer to keep this PR focused on the CUDA variant and then have another PR for ROCm.

Thank you @SomeoneSerge for another review, I will try to work in the suggestions in the next couple of days.
