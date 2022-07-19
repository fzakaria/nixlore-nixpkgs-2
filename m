From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.24.06 -> 6.26.04
Date: Tue, 19 Jul 2022 16:18:22 +0000
Message-ID: <182037.c1189287234@nixpkgs.nixlore.dev>
In-Reply-To: <182037@nixpkgs.nixlore.dev>
References: <182037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182037#issuecomment-1189287234
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking at the original pull request for `llvm`: https://reviews.llvm.org/D80871

Not sure if the `llvm/tools/llvm-readobj/ELFDumper.cpp` should also be patched? Maybe `root` itself never uses this tool so the change is not carried over?
