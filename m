From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Bootstrap on RISC-V using gccgo
Date: Sun, 22 Jan 2023 00:03:06 +0000
Message-ID: <211717.c1399360935@nixpkgs.nixlore.dev>
In-Reply-To: <211717@nixpkgs.nixlore.dev>
References: <211717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211717#issuecomment-1399360935
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just added a patch to support Sv57 addressing to 1.18 and 1.19 (already in 1.20), which fixes Go binaries on QEMU with newer kernels. I think it should be applied unconditionally. Should I open a separate PR targeting staging?
