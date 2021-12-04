From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Sat, 04 Dec 2021 12:56:59 +0000
Message-ID: <148535.c986023088@nixpkgs.nixlore.dev>
In-Reply-To: <148535@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#issuecomment-986023088
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And we're probably good again... My tests are waiting for kernel rebuild to finish now, I'll post the result tomorrow if I'm faster than ofBorg (EDIT: [ofBorg won](https://logs.nix.ci/?key=nixos/nixpkgs.148535&attempt_id=c13aaa08-ffb3-46a9-9dfe-246b6783ef38), probably by far.. new tests ran on new kernel just fine)

So that workaround isn't 100% fool-proof, but this one is a bona fide bug so I guess we can just deal with these from time to time.. I've commented on https://github.com/iovisor/bpftrace/issues/2068 asking what their plan is for this bug, they just pinned libbpf 0.5.0 in their CI for now
