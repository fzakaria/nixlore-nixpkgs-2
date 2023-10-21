From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware/cpu/x86/msr: init
Date: Sat, 21 Oct 2023 23:21:20 +0000
Message-ID: <258994.rc1367810548@nixpkgs.nixlore.dev>
In-Reply-To: <258994.r1691347451@nixpkgs.nixlore.dev>
References: <258994@nixpkgs.nixlore.dev> <258994.r1691347451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258994#discussion_r1367810548
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -581,3 +581,5 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - More jdk and jre versions are now exposed via `java-packages.compiler`.
>  
>  - The sets `haskell.packages` and `haskell.compiler` now contain for every ghc version an attribute with the minor version dropped. E.g. for `ghc8107` there also now exists `ghc810`. Those attributes point to the same compilers and packagesets but have the advantage that e.g. `ghc92` stays stable when we update from `ghc925` to `ghc926`.
> +
> +- The Linux kernel module `msr` (see [`msr(4)`](https://man7.org/linux/man-pages/man4/msr.4.html)), which provides an interface to read and write the model-specific registers (MSRs) of an x86 CPU, can now be configured via `hardware.cpu.x86.msr`.

This is 21.11 release notes, not 23.11
