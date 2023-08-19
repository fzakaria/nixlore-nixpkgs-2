From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Vim plugins
Date: Sat, 19 Aug 2023 10:58:43 +0000
Message-ID: <248762.c1684918505@nixpkgs.nixlore.dev>
In-Reply-To: <248762@nixpkgs.nixlore.dev>
References: <248762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248762#issuecomment-1684918505
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting both the plugin updates (dba9024143b5b7027c66d3358164b54b5449c043) and the tree sitter grammar updates (ef82c69693a25d682b078d422fd08951ecc73c67) fixed the issue for me.

Can we revert this PR? neovim is pretty much unusable for me with this PR.
