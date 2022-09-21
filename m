From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin 6.12 failed to build
Date: Wed, 21 Sep 2022 14:52:50 +0000
Message-ID: <191511.c1253827246@nixpkgs.nixlore.dev>
In-Reply-To: <191511@nixpkgs.nixlore.dev>
References: <191511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191511#issuecomment-1253827246
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, not really. I use my branch `current` which I regularly update, which includes my cherry-picked commits.
The commit you picked reflects the status of `master` at the time of the commit of pgadmin (and obviously the changes to pgadmin)

You just need to be aware that due to the pinning, a `nix flake update` will not update `nixpkgs` currently and should probably be reverted once the PR got merged.
