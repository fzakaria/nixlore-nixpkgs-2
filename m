From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.1.7 -> 21.2.1
Date: Fri, 20 Aug 2021 12:36:46 +0000
Message-ID: <130259.c902660833@nixpkgs.nixlore.dev>
In-Reply-To: <130259@nixpkgs.nixlore.dev>
References: <130259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130259#issuecomment-902660833
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/darwin-maintainers `mesa.tests.devDoesNotDependOnLLVM` (acbfd3f7c09e4df7300261d85edf586c8a5028af) does seem to fail on Darwin:
```
building '/nix/store/mk0myh1m49ip93lsififlz01mvpijqfi-mesa-dev-does-not-depend-on-llvm.drv'...
output '/nix/store/g7dwx6dip1mawg0snpn5gaar94rx2019-mesa-dev-does-not-depend-on-llvm' is not allowed to refer to the following paths:
  /nix/store/127yj1vk4vka86a8j28lyxxcfxxyrd79-mesa-21.2.1-drivers
error: build of '/nix/store/mk0myh1m49ip93lsififlz01mvpijqfi-mesa-dev-does-not-depend-on-llvm.drv' failed
```
- https://github.com/NixOS/nixpkgs/pull/130259/checks?check_run_id=3381446245
- https://logs.nix.ci/?key=nixos/nixpkgs.130259&attempt_id=707f9fe2-e1dd-447c-a239-44c716f1e6a4

Mesa 2.1.7 is still fine: https://hydra.nixos.org/job/nixpkgs/staging-next/mesa.x86_64-darwin

I cannot handle Darwin regressions.
