From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Fri, 01 Sep 2023 19:07:29 +0000
Message-ID: <252244.c1703208126@nixpkgs.nixlore.dev>
In-Reply-To: <252244@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#issuecomment-1703208126
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this merge broke build of `emacs` attribute on x86_64-darwin and it remains broken with the same error on the latest nixpkgs master.  Hydra:
https://hydra.nixos.org/job/nixpkgs/trunk/emacsPackages.emacs.x86_64-darwin

EDIT: perhaps I don't need to say it, but that build takes down thousands of packages with it.  I just noticed when triaging mass regressions on staging-next; I'm interested neither in emacs nor in darwin stuff, really.
