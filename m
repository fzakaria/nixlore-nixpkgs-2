From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: update, add nvim-lightline-lsp and lightline-lsp
Date: Thu, 24 Feb 2022 10:01:46 +0000
Message-ID: <161562.c1049684725@nixpkgs.nixlore.dev>
In-Reply-To: <161562@nixpkgs.nixlore.dev>
References: <161562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161562#issuecomment-1049684725
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one cannot use `./update.py --add <repo>` as _indicated in the documentation_ as the way to add a plug-in.

Can you put an example of this in the motivation section of the PR? I haven't run into issues with that command before.

> Should I remove the whole vimPlugins: update commit as a whole instead?

No, it's okay for that to stay in, as it is expected behaviour: the update script always creates it on your behalf.
