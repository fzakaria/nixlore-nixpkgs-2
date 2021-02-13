From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.25.0 -> 0.25.1
Date: Sat, 13 Feb 2021 22:08:47 +0000
Message-ID: <113042.c778684977@nixpkgs.nixlore.dev>
In-Reply-To: <113042@nixpkgs.nixlore.dev>
References: <113042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113042#issuecomment-778684977
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113042` at 94109e5b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- fontpreview <https://gist.github.com/3e6b8231ba82e45d57e5e0dc10d9598c>
- fzf <https://gist.github.com/48ecaf8406496be2cd1f7657837b641f>
- fzf-zsh <https://gist.github.com/332b564f091ae084927d9030a3df02f6>
- haskellPackages.neuron <https://gist.github.com/93a4feaa1ba1c59aa9f94880367855da>
- navi <https://gist.github.com/1fbca358d17f0ce45a0cdf7107016a3e>
- neuron-notes <https://gist.github.com/467c7b602d5aa0ccf1ae32fa3f220a36>
- spacevim <https://gist.github.com/8a48446620781b2b0d55236eb9fed304>
- tmuxPlugins.tmux-fzf <https://gist.github.com/bfc607d35c17fea62a2d42dbe61da841>
- vimPlugins.fzf-vim <https://gist.github.com/0ba3f54a3581efa99720a31152f92d96>
- vimPlugins.fzfWrapper <https://gist.github.com/22232e26aa4a53bdd64c862c23abd912>
- xmloscopy <https://gist.github.com/c743c8201cc58686e67591e0460fa8e4>
- zoxide <https://gist.github.com/ab374411e167f7022a27fd27456bb224>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/misc/fzf/default.nix:22:3:
```
   |
22 |   buildFlagsArray = [
   |   ^
```
