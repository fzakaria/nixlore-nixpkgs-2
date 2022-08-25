From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: 0.8.1 -> 1.0.0
Date: Thu, 25 Aug 2022 12:00:39 +0000
Message-ID: <187978.c1227164099@nixpkgs.nixlore.dev>
In-Reply-To: <187978@nixpkgs.nixlore.dev>
References: <187978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187978#issuecomment-1227164099
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Sorry I meant to link to https://github.com/martinetd/nixpkgs/commits/libbpf_1.0 -- doesn't change much anyway; as pointed out that's not in master yet because it wouldn't work here on its own)


I can also confirm bcc 0.25.0 works with libbpf 1.0.0 -- this one also compiles with libbpf 0.8.1 (positively surprised here!) so I can open a separate PR for it as soon as I got bpftrace sorted out to work with it; although we can also group it together with this I have no preference.

(I'd also like to upgrade the llvm toolchain used for bcc/bpftrace while we're doing this -- llvm 11 is getting a bit old and while it appears to work I'd be more comfortable with llvm13... and -that- definitely belongs in a different PR... It's just a matter of specifying `llvmPackages = llvmPackages_13` in all-packages. But as long as the newer version works I see no reason to push for this here; will do that after bpftrace fix)
