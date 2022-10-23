From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable amd_pstate
Date: Sun, 23 Oct 2022 16:40:46 +0000
Message-ID: <197295.c1288151281@nixpkgs.nixlore.dev>
In-Reply-To: <197295@nixpkgs.nixlore.dev>
References: <197295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197295#issuecomment-1288151281
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They do, that's why most (all) distributions build the kernel with `amd_pstate` as a module that can be enabled manually. By default, `acpi-cpufreq` is used.

I've been using the Xanmod kernel for quite a while, and it has `amd_pstate` enabled by default. It hasn't caused any issues on my machine, but maybe it does on other hardware.

https://github.com/NixOS/nixpkgs/blob/d0e29ed800e2d65de41eabe3b5ca0e42dd74d2a2/pkgs/os-specific/linux/kernel/xanmod-kernels.nix#L43
