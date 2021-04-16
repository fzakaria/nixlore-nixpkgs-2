From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_12: 12.0.0-rc5 -> 12.0.0
Date: Fri, 16 Apr 2021 07:29:46 +0000
Message-ID: <119541.c820977911@nixpkgs.nixlore.dev>
In-Reply-To: <119541@nixpkgs.nixlore.dev>
References: <119541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119541#issuecomment-820977911
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't new but occasionally we get error in one test: https://hydra.nixos.org/build/141548680
```
Failed Tests (1):
  LLVM :: tools/llvm-exegesis/X86/uops-CMOV16rm-noreg.s
```
Not sure what to do about the cases; so far they just got restarted until succeeding.
