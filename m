From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable EFI_ZBOOT for generic compression support
Date: Mon, 01 Jul 2024 19:14:14 +0000
Message-ID: <239721.c2200850808@nixpkgs.nixlore.dev>
In-Reply-To: <239721@nixpkgs.nixlore.dev>
References: <239721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239721#issuecomment-2200850808
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also interested in this, as `rust-hypervisor` is not happy with the too large kernels we currently produce. I summarized the situation in https://b.tvl.fyi/issues/407.

I was just dumb, and used the wrong kernel output (from the `dev` output). `${myKernel}/${stdenv.hostPlatform.linux-kernel.target}` actually has a somewhat reasonable size on aarch64-linux too. This is probably still important to get the number down further?
