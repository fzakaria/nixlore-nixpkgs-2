From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator may cause crashes
Date: Sun, 18 Oct 2020 09:44:33 +0000
Message-ID: <100799.c711142913@nixpkgs.nixlore.dev>
In-Reply-To: <100799@nixpkgs.nixlore.dev>
References: <100799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100799#issuecomment-711142913
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both llvmPackages_10 and llvmPackages on master segmentation fault as well.

@DieGoldeneEnte:
- Please `nixos-rebuild boot --upgrade` so we are on the same kernel version, Linux 5.8.14.
- Please make sure `hardware.cpu.amd.updateMicrocode` or `hardware.cpu.intel.updateMicrocode` are true.
- Just to be sure, does `git status` say `nothing to commit, working tree clean`?
- What CPU microarchitecture are you using? I am using Zen+.
