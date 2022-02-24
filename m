From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: update, add nvim-lightline-lsp and lightline-lsp
Date: Thu, 24 Feb 2022 09:58:29 +0000
Message-ID: <161562.c1049681718@nixpkgs.nixlore.dev>
In-Reply-To: <161562@nixpkgs.nixlore.dev>
References: <161562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161562#issuecomment-1049681718
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ners I feel like the python changes are relevant, if only because one cannot use `./update.py --add <repo>` as *indicated in the documentation* as the way to add a plug-in.

Rebased to remove the `surround-nvim` changes. Should I remove the whole `vimPlugins: update` commit as a whole instead?
