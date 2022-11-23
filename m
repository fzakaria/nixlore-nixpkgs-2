From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: reorder git-and-tools expressions
Date: Wed, 23 Nov 2022 13:55:00 +0000
Message-ID: <202465.c1325101218@nixpkgs.nixlore.dev>
In-Reply-To: <202465@nixpkgs.nixlore.dev>
References: <202465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202465#issuecomment-1325101218
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you're basically reverting https://github.com/NixOS/nixpkgs/pull/109396?

Partially, I would say.

Forcing anyone to prefix everything with `gitAndTools.` is bad, this is not my idea.

They will all stay in the top-level - but transparently, using `inherit (recurseIntoAttrs <path to git and tools>) <the git tools>`.

Hopefully no one will notice...
