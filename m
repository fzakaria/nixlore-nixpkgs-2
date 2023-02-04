From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpftrace: 0.16.0 -> 0.17.0
Date: Sat, 04 Feb 2023 00:18:26 +0000
Message-ID: <214001.c1416551291@nixpkgs.nixlore.dev>
In-Reply-To: <214001@nixpkgs.nixlore.dev>
References: <214001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214001#issuecomment-1416551291
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test didn't pass on aarch64 (not much details, "machine # ERROR: Error attaching probe: kfunc:nf_tables:nft_trans_alloc_gfp"...), so much for assuming the VM environment would be similar enough...

I don't have any powerful aarch64 machine so it'll take a while to reproduce (I don't even know if this board can run qemu in our test configuration... probably if I figure how to disable kvm...); might want to revert my extra check if it becomes a problem.
