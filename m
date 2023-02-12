From: "nirs" <nirs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Sun, 12 Feb 2023 19:59:18 +0000
Message-ID: <215551.r1294776009@nixpkgs.nixlore.dev>
In-Reply-To: <215551@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#pullrequestreview-1294776009
X-GitHub-Login: nirs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me.

I opened an issue in blkhash for the build failure on darwin:
https://gitlab.com/nirs/blkhash/-/issues/75

I think we can limit the build to Linux for now, and add darwin support
when blkhash is fixed.

Also tested on Fedora 37 with single user Nix setup.
