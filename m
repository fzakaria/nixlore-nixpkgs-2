From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Sat, 04 Dec 2021 09:37:09 +0000
Message-ID: <148535.c985999205@nixpkgs.nixlore.dev>
In-Reply-To: <148535@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#issuecomment-985999205
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

force pushed with:
- fixed bcc build (updated hash, put libbpf in the right place and cmake flags) - I've also checked by the way that the failure with 0.6.0 is what I thought it was, I'm somewhat confident it should build with the right linux/btf.h
- re-added @saschagrunert to libbpf maintainers

I need to afk now, will move tests to passthru.tests after dinner
