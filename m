From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove obsolete attribute goPackagePath in buildGoModule derivations
Date: Mon, 10 Aug 2020 17:23:41 +0000
Message-ID: <95092.c671484409@nixpkgs.nixlore.dev>
In-Reply-To: <95092@nixpkgs.nixlore.dev>
References: <95092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95092#issuecomment-671484409
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 95092` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:
- vimPlugins.YouCompleteMe

- ycmd

  26 packages built:
- age

- caddy

- coredns

- drone

- godef

- gomodifytags

- gomuks

- gopkgs

- gosec

- hcloud

- iamy

- kapow

- kind

- kube3d

- matterbridge

- oneshot

- reftools

- sensu-go-agent

- sensu-go-backend

- sensu-go-cli

- shadowfox

- styx

- tailscale

- telegraf

- vimPlugins.vim-go

- zsh-history

  error message:
```
warning: unknown setting 'experimental-features'
error: --- Error --- nix-daemon
builder for '/nix/store/yvxz7pvrr0vgr3iav8iv14ifh2mx7l2a-racerd-unstable-2019-09-02.drv' failed with exit code 101; last 10 log lines:
      = note: consider migrating to the new asm! syntax specified in RFC 2873
      = note: alternatively, switch to llvm_asm! to keep your code working as it is
  
  error: aborting due to 2 previous errors
  
  error: could not compile `parking_lot`.
  
  To learn more, run the command again with --verbose.
  warning: build failed, waiting for other jobs to finish...
  error: build failed
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/v3lr5z3s2v1zsx5phzlhdwk2wshg0rn7-ycmd-2020-02-22.drv' failed to build
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/ih99wk8zbn7fwa223difq1b71nnzg7y4-vimplugin-YouCompleteMe-2020-07-21.drv' failed to build
```
