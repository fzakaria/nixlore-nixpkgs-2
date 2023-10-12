From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux_xanmod, linux_xanmod_latest: cleanup extra config
Date: Thu, 12 Oct 2023 06:35:24 +0000
Message-ID: <255683.c1758997386@nixpkgs.nixlore.dev>
In-Reply-To: <255683@nixpkgs.nixlore.dev>
References: <255683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255683#issuecomment-1758997386
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `KFENCE` enable in xanmod

I think KFENCE is safe to enable for all kernels >= 5.12. From https://www.kernel.org/doc/html/latest/dev-tools/kfence.html:

> Kernel Electric-Fence (KFENCE) is a low-overhead sampling-based memory safety error detector. KFENCE detects heap out-of-bounds access, use-after-free, and invalid-free errors.
> KFENCE is designed to be enabled in production kernels, and has near zero performance overhead.
