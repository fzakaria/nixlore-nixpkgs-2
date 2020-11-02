From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: 1.6.0 -> 1.7.0
Date: Mon, 02 Nov 2020 18:35:55 +0000
Message-ID: <101917.c720651211@nixpkgs.nixlore.dev>
In-Reply-To: <101917@nixpkgs.nixlore.dev>
References: <101917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101917#issuecomment-720651211
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AArch64 fails with

```
aten/src/ATen/native/cpu/GridSamplerKernel.cpp.DEFAULT.cpp:519:3: internal compiler error: Max. number of generated reload insns per insn is achieved (90)
```

Could be this issue:
https://gcc.gnu.org/bugzilla/show_bug.cgi?id=96796
