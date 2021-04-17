From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_12.llvm fails to build on wendy
Date: Sat, 17 Apr 2021 00:51:04 +0000
Message-ID: <119673.c821738750@nixpkgs.nixlore.dev>
In-Reply-To: <119673@nixpkgs.nixlore.dev>
References: <119673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119673#issuecomment-821738750
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://p.lukegb.com/IdeallyDashingPelican.yaml is the CMOV16rm-uops.yaml (can't upload it here because it's not a supported GitHub filetype, apparently).

To be more precise, the test that is failing is this one: https://github.com/llvm/llvm-project/blob/main/llvm/test/tools/llvm-exegesis/X86/uops-CMOV16rm-noreg.s
