From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: 4.0.8 -> 4.0.9
Date: Wed, 05 May 2021 23:57:23 +0000
Message-ID: <121861.c833123094@nixpkgs.nixlore.dev>
In-Reply-To: <121861@nixpkgs.nixlore.dev>
References: <121861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121861#issuecomment-833123094
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121861` at 4901ca4f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- anbox
- haskellPackages.bindings-lxc
- lxc
- lxd
- pipework
- rubyPackages.ruby-lxc (rubyPackages_2_6.ruby-lxc)
- rubyPackages_2_7.ruby-lxc
- rubyPackages_3_0.ruby-lxc

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/lxc/default.nix:28:5:
```
   |
28 |     ./support-db2x.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 121861` at 4901ca4f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- anbox
- haskellPackages.bindings-lxc
- lxc
- lxd
- pipework
