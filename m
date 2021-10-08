From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compilation against `<bpf/btf.h>` on pre-5.13 kernels (including bpftrace)
Date: Fri, 08 Oct 2021 08:27:13 +0000
Message-ID: <140930.c938448169@nixpkgs.nixlore.dev>
In-Reply-To: <140930@nixpkgs.nixlore.dev>
References: <140930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140930#issuecomment-938448169
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this is needed? Since the user-facing linux headers are backwards-compatible, our global linuxHeaders is at 5.14. Any package should pick up those headers via glibc. I'm able to build `linuxPackages_5_10.bpftrace` just fine on master.
