From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: adds support for windows games
Date: Mon, 10 Jan 2022 04:53:51 +0000
Message-ID: <154238.c1008543406@nixpkgs.nixlore.dev>
In-Reply-To: <154238@nixpkgs.nixlore.dev>
References: <154238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154238#issuecomment-1008543406
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a fan of this, there are also plenty of games that are linux native and don't need wine to run.
Users shouldn't be forced to pull in over 600mb of dependencies for something they probably don't need. There's also many wine forks (e.g. proton) that a user might want to use instead.

If anything, this should be an optional flag to enable wrapping (should be a wrapper derivation to avoid rebuilding), to force the user to install wine in his environment, or a nixos module which makes either of those options more convenient.
