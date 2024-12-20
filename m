From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Fri, 20 Dec 2024 19:54:51 +0000
Message-ID: <197885.c2557636026@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2557636026
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not seeing a significant improvement in composable_kernel compilation time from applying https://github.com/gentoo/gentoo/blob/582df03a0d0cb5e61661f64ee629e8d2d0e9ba6b/sci-libs/composable-kernel/files/composable-kernel-6.3.0-no-inline-all.patch

This is on rocm-6.3.0 + a few patches, some related to the inline pass performance issues. https://github.com/LunNova/llvm-project-rocm/commits/lunnova/rocm-6.3.x-optimized/
