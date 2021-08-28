From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13: 13.0.0-rc1 -> 13.0.0-rc2
Date: Sat, 28 Aug 2021 09:33:52 +0000
Message-ID: <135923.c907600752@nixpkgs.nixlore.dev>
In-Reply-To: <135923@nixpkgs.nixlore.dev>
References: <135923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135923#issuecomment-907600752
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The AArch64 build of `llvmPackages_13.compiler-rt-libc` is failing but that unrelated to this PR as the `rc1` builds are also failing:
- https://hydra.nixos.org/build/151372391
- https://hydra.nixos.org/log/xi03k8m8z6l63ph2qamw9hmzdxhq0v1a-compiler-rt-libc-13.0.0-rc1.drv
- https://hydra.nixos.org/job/nixpkgs/trunk/llvmPackages_13.compiler-rt-libc.aarch64-linux/all
