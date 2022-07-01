From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kexec-tools fails to cross-compile for powerpc64
Date: Fri, 01 Jul 2022 08:22:15 +0000
Message-ID: <179714.c1172078308@nixpkgs.nixlore.dev>
In-Reply-To: <179714@nixpkgs.nixlore.dev>
References: <179714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179714#issuecomment-1172078308
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other note: it seems that the nettle library only supports ELFv1 for ppc64be. From the [README](https://git.lysator.liu.se/nettle/nettle/-/blob/cbb93c3d1121feb40c2642d3b9b920a3e71b2e69/powerpc64/README):

> Big-endian systems only support ELFv1 ABI
