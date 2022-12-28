From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Wed, 28 Dec 2022 12:03:20 +0000
Message-ID: <207109.c1366600855@nixpkgs.nixlore.dev>
In-Reply-To: <207109@nixpkgs.nixlore.dev>
References: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109#issuecomment-1366600855
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm afraid I'm not able to give much insight about this myself, as I don't have CUDA/ROCm capable GPU (...unless Steam Deck APU?).

Well, isn't the steam deck gpu basically an RDNA2 GPU? That should work. 

@Madouura what's your hardware and where you define the GPU stuff in your config? I may have done mistakes in my config. But yeah, it's based on that staging commit.
