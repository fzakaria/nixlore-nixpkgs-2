From: "DavidTruby" <DavidTruby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Mon, 02 Oct 2023 22:54:08 +0000
Message-ID: <258614.c1743882554@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1743882554
X-GitHub-Login: DavidTruby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anything I can do to help you with this? I work on LLVM (flang mostly) and use NixOS so would love to have this working!
I can at the very least test on AArch64 Linux but can also take a concrete look at one of the issues you aren't working on?
Edit: I notice you don't have MLIR or Flang in your works/broken list; I think it's worth adding these now that LLVM 17 is out as they're a lot more stable than they were in 16 and before.
