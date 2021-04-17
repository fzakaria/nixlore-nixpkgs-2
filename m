From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_12.llvm fails to build on wendy
Date: Sat, 17 Apr 2021 02:10:51 +0000
Message-ID: <119673.c821750155@nixpkgs.nixlore.dev>
In-Reply-To: <119673@nixpkgs.nixlore.dev>
References: <119673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119673#issuecomment-821750155
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Replication notes

If you spin up a VM using the CPU profile that at least virt-manager calls "Opteron_G1", then you can reproduce this using the LLVM tests. That's not quite the same as the CPU reported on wendy (Opteron_G1: k8-sse3; wendy: amdfam10), but it exhibits the same problem.
