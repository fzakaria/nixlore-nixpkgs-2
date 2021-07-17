From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: 4.0.9 -> 4.0.10
Date: Sat, 17 Jul 2021 02:33:33 +0000
Message-ID: <130416.c881802811@nixpkgs.nixlore.dev>
In-Reply-To: <130416@nixpkgs.nixlore.dev>
References: <130416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130416#issuecomment-881802811
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130416` at f3d55bc2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- anbox
- haskellPackages.bindings-lxc
- lxc
- lxd
- pipework
- rubyPackages.ruby-lxc (rubyPackages_2_7.ruby-lxc)
- rubyPackages_2_6.ruby-lxc
- rubyPackages_3_0.ruby-lxc

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/lxc/default.nix:28:5:
```
   |
28 |     ./support-db2x.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 130416` at f3d55bc2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- anbox
- haskellPackages.bindings-lxc
- lxc
- lxd
- pipework
