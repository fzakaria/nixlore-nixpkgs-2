From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compilation against `<bpf/btf.h>` on pre-5.13 kernels (including bpftrace)
Date: Fri, 08 Oct 2021 08:41:29 +0000
Message-ID: <140930.c938457647@nixpkgs.nixlore.dev>
In-Reply-To: <140930@nixpkgs.nixlore.dev>
References: <140930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140930#issuecomment-938457647
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel update only got to nixpkgs master a few days ago (c55acca2a).  Now I'd also think that we don't need this PR.  https://hydra.nixos.org/job/nixpkgs/trunk/linuxKernel.packages.linux_5_10.bpftrace.x86_64-linux
