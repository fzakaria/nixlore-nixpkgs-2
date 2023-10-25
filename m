From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs
Date: Wed, 25 Oct 2023 09:12:12 +0000
Message-ID: <259725.c1778842044@nixpkgs.nixlore.dev>
In-Reply-To: <259725@nixpkgs.nixlore.dev>
References: <259725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259725#issuecomment-1778842044
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR to reflect the patch from @SharzyL .

In a separate commit I made circt compile separate from LLVM.
@sequencer would you be able to check if this implementation still has all the files needed to use in chisel?
https://github.com/pineapplehunter/nixpkgs/tree/circt-split-llvm/pkgs/development/compilers/circt
