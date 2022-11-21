From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] blesh: init module
Date: Mon, 21 Nov 2022 20:00:37 +0000
Message-ID: <201345.c1322576091@nixpkgs.nixlore.dev>
In-Reply-To: <201345@nixpkgs.nixlore.dev>
References: <201345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201345#issuecomment-1322576091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I don't understand why ofborg is failing.

you need to rebase on master

> Are you suggesting not to add any config options other than `programs.bash.blesh.extraConfig`?

What else should we do? Copy all the options from the wiki? Then we should rather do a generic style setting where we couldn't allow more complex shell things.

> Also, with using blesh like this, my PS1 customizations in `~/.bashrc` aren't respected.

That works for me when setting PS* between sourcing and attaching.
