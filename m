From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx: drop imagemagick dependency
Date: Fri, 24 Sep 2021 09:42:58 +0000
Message-ID: <135031.c926492811@nixpkgs.nixlore.dev>
In-Reply-To: <135031@nixpkgs.nixlore.dev>
References: <135031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135031#issuecomment-926492811
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seriously confused wether this commit made it into master.

When looking at the GitHub web interface, it says that https://github.com/NixOS/nixpkgs/commit/406d8cbf687514b2992bce0f3bec7ace6b29515a is in `master` and also in no other branch.

Also on my local uptodate git checkout, `git branch --remotes --contains 406d8cbf687514b2992bce0f3bec7ace6b29515a` returns `origin/staging`, among a lot of other branches.

But both on the [GitHub web interface](https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/python-modules/sphinx) as well as on my local checkout via `git log origin/master pkgs/development/python-modules/sphinx/default.nix`, the commit isn't listed at all? Also the actual change very clearly isn't existent in `master`, as I confirmed by looking at the files both in the web view as well as locally.

What the hell? And here I was thinking I'd understand Git.
