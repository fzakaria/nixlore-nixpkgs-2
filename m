From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update tree-sitter grammars
Date: Thu, 02 Jun 2022 07:18:47 +0000
Message-ID: <174740.r993106729@nixpkgs.nixlore.dev>
In-Reply-To: <174740@nixpkgs.nixlore.dev>
References: <174740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174740#pullrequestreview-993106729
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested by doing:

```
nix-review pr 174740
nixos-rebuild test --override-input nixpkgs-unstable /home/minijackson/.cache/nixpkgs-review/pr-174740/nixpkgs
```

The nix queries of nvim-treesitter work again.

Doing `:checkhealth nvim-treesitter` shows that only the kotlin queries error out, but I seem to remember that it was failing before.

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
