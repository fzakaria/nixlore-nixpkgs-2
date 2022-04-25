From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: update grammars
Date: Mon, 25 Apr 2022 14:25:39 +0000
Message-ID: <170202.c1108647587@nixpkgs.nixlore.dev>
In-Reply-To: <170202@nixpkgs.nixlore.dev>
References: <170202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170202#issuecomment-1108647587
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested the issue mentioned here? #165722

Oops, I'm always using [my own fork of `tree-sitter-nix` and queries](https://github.com/oxalica/tree-sitter-nix), since the original author seems not quite available, and haven't realized the breakage.
I reverted its update for now. Maybe we should open a PR to `nvim-treesitter` to update queries first.
