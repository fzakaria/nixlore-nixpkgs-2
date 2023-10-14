From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: fix treesitter updates
Date: Sat, 14 Oct 2023 19:37:29 +0000
Message-ID: <260927.c1763158381@nixpkgs.nixlore.dev>
In-Reply-To: <260927@nixpkgs.nixlore.dev>
References: <260927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260927#issuecomment-1763158381
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Could you try this version please ? I have had an issue the first time I ran it but then it disappeared, I am not sure if the nix eval realizes the store path :s
```
nix eval --extra-experimental-features nix-command --impure --json --expr '(import <localpkgs> { }).vimPlugins.nvim-treesitter.src' --nix-path localpkgs=/home/teto/nixpkgs
```
