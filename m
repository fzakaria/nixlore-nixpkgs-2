From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update.nix: Remove unicode from message
Date: Wed, 05 Apr 2023 14:15:44 +0000
Message-ID: <224746.c1497566776@nixpkgs.nixlore.dev>
In-Reply-To: <224746@nixpkgs.nixlore.dev>
References: <224746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224746#issuecomment-1497566776
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of those `->` commits are coming from the update bots without human involvement and could be tweaked either way. +1 for Unicode support; Unicode lets you mean what you say (that is in this case a *rightwards arrow*, not *dash greater than*).

> I don't even know how to type the unicode version on my keyboard.

If you commit via the CLI `git commit` will likely bring you into a Vim-compatible editor to format your commit message. The [diagraph](https://vimhelp.org/digraph.txt.html) is `->`, or with default bindings `<C-k>->`, or `Ctrl+k` then `-` then `>`.

If using the `Compose` key, you can type `Compose - >`.

If you use Kitty, you use `Crtl+Shift+U` to bring up the Unicode picker & type (or partially type) `Rightwards arrow`.

You can also make your own macro, or add it to a keyboard layer if it is used enough (I added it to my phone keyboard).
