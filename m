From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: prefix version with commit-
Date: Sun, 26 Mar 2023 23:02:02 +0000
Message-ID: <223310.c1484252586@nixpkgs.nixlore.dev>
In-Reply-To: <223310@nixpkgs.nixlore.dev>
References: <223310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223310#issuecomment-1484252586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you using nvd? because I'm not sure that this fixes the issue

Nope, I use ``nix store diff-closures``.

I mainly want to prevent those changes which frequently appear:

```
bash-grammar: 7f9506c → ∅, -483.0 KiB
bash-grammar-b338fa9: ∅ → ε, +483.0 KiB
```
