From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Remove `SNAP_NAME=firefox` in wrapper
Date: Mon, 19 Apr 2021 08:23:50 +0000
Message-ID: <119849.c822276082@nixpkgs.nixlore.dev>
In-Reply-To: <119849@nixpkgs.nixlore.dev>
References: <119849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119849#issuecomment-822276082
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, that line still exists in the current version of the package.

https://github.com/NixOS/nixpkgs/blob/b5b66b1c80409e6e86dd9a3623f98edc4ece8020/pkgs/applications/networking/browsers/firefox/wrapper.nix#L266-L268

You should make a PR against `master` first to fix it on unstable, then `git cherry-pick` the merged commit for a backport to 20.09.
