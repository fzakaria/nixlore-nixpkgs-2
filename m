From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.vadimcn.vscode-lldb: 1.5.3 -> 1.6.1 and refactor
Date: Fri, 05 Feb 2021 15:33:20 +0000
Message-ID: <101179.c774105822@nixpkgs.nixlore.dev>
In-Reply-To: <101179@nixpkgs.nixlore.dev>
References: <101179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101179#issuecomment-774105822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 101179` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- vscode-extensions.vadimcn.vscode-lldb: log was empty

1 package built:

- vscode-extensions.matklad.rust-analyzer
```
error: --- Error -----------------------------------------------------------------------------------------------------------------------------------------------------------------------
nixbuilder for '/nix/store/armn7hc6ljgm5m1k33irk00qnlgbsrk1-vscode-lldb-adapter-1.6.1.drv' failed with exit code 101; last 10 log lines:
___cpp_closure_17014716006298275771 in liblldb-b0d0b3ec9b2efe72.rlib(cpp_closures.o)
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
error: aborting due to previous error
error: could not compile `codelldb`
To learn more, run the command again with --verbose.
error: --- Error -----------------------------------------------------------------------------------------------------------------------------------------------------------------------
nix1 dependencies of derivation '/nix/store/755mzzqcahpph93xkqqi5zpvd9hdix04-vscode-extension-vscode-lldb.drv' failed to build
error: --- Error -----------------------------------------------------------------------------------------------------------------------------------------------------------------------
nix1 dependencies of derivation '/nix/store/h7k7p26l4mkki727d5ql76draffhyfj3-env.drv' failed to build
```
