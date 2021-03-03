From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add CELPA to Emacs package lists
Date: Wed, 03 Mar 2021 16:20:35 +0000
Message-ID: <103047.c789836671@nixpkgs.nixlore.dev>
In-Reply-To: <103047@nixpkgs.nixlore.dev>
References: <103047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103047#issuecomment-789836671
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would put it first. It has a smaller number of packages and they are newer than the others.

 I am personally against this. It [overrides the recipe of yasnippet](https://github.com/conao3/celpa/blob/master/recipes/yasnippet) to use conao3's fork, which means it is not 100% compliant with the current ELPA/MELPA/etc. ecosystem. Yasnippet seems to be inactive now, but [the original repository](https://github.com/joaotavora/yasnippet) has received one bugfix commit which is unavailable in his fork yet. This can happen in other packages too.

Because he is creating another Emacs world, how about creating another [overlay](https://github.com/nix-community/emacs-overlay) for CELPA?
