From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.25.0 -> 0.25.1
Date: Sat, 13 Feb 2021 23:07:04 +0000
Message-ID: <113042.c778691066@nixpkgs.nixlore.dev>
In-Reply-To: <113042@nixpkgs.nixlore.dev>
References: <113042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113042#issuecomment-778691066
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113042` at 94109e5b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- zoxide

  2 packages failed to build:

- haskellPackages.neuron
- neuron-notes

  7 packages built:

- fontpreview <https://gist.github.com/3033fa70a2f265c54aa5973b0ce6c3dd>
- fzf <https://gist.github.com/c488c9d05452dca980c867dafbf06df0>
- fzf-zsh <https://gist.github.com/39390966bc089091cdb890a20a0429f9>
- navi <https://gist.github.com/884fbd5bf530dd7e37703d440cd42ac2>
- spacevim <https://gist.github.com/b0fc77161262e1a0de29d5a6effba020>
- tmuxPlugins.tmux-fzf <https://gist.github.com/ef6edb328d8ed223310e7521650292ad>
- xmloscopy <https://gist.github.com/bd3d3a10a1e63d7845c1b9e169a47677>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/misc/fzf/default.nix:22:3:
```
   |
22 |   buildFlagsArray = [
   |   ^
```
