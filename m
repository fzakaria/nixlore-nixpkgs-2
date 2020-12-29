From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix nixUnstable cross compilation
Date: Tue, 29 Dec 2020 22:45:26 +0000
Message-ID: <107909.c752266673@nixpkgs.nixlore.dev>
In-Reply-To: <107909@nixpkgs.nixlore.dev>
References: <107909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107909#issuecomment-752266673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107909` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- disnix
- dydisnix
- nix-update
- nixFlakes (nixUnstable)
- nixpkgs-review

builder for '/nix/store/9yirjf9c1hnihy53kjlr85x3igz5rhi3-nix-2.4pre20201228_abbf9df.drv' failed with exit code 2; last 10 log lines:
+ '[' /private/tmp/nix-build-nix-2.4pre20201228_abbf9df.drv-0/nix-test/user-envs/store/7yv2aa65r6riifjs17a3v33j4mwc7wmi-user-environment = /private/tmp/nix-build-nix-2.4pre20201228_abbf9df.drv-0/nix-test/user-envs/store/7yv2aa65r6riifjs17a3v33j4mwc7wmi-user-environment ']'
+ nix-env -i /private/tmp/nix-build-nix-2.4pre20201228_abbf9df.drv-0/nix-test/user-envs/store/7s318sd6cn6bxl4c9jcjzgjfmj0p4dhn-foo-1.0
installing 'foo-1.0'
error: --- EndOfFile --- nix-env
unexpected EOF reading a line
make: *** [mk/lib.mk:110: tests/user-envs.sh.test] Error 1
make: *** Waiting for unfinished jobs....
ran test tests/gc-runtime.sh... [PASS]
ran test tests/lang.sh... [PASS]
ran test tests/fixed.sh... [PASS]
