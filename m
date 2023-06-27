From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-yarn-deps: add `fixup-yarn-lock` command to fixup a yarn.lock
Date: Tue, 27 Jun 2023 18:26:16 +0000
Message-ID: <214062.c1610016925@nixpkgs.nixlore.dev>
In-Reply-To: <214062@nixpkgs.nixlore.dev>
References: <214062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214062#issuecomment-1610016925
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want to _replace_ the fixup_yarn_lock with this new version, or have both in parallel? Should existing users of fixup_yarn_lock be moved over?

Ideally all users should be able to move, but given it works differently to `fixup_yarn_lock`, it could cause problems. Also `fixup_yarn_lock` is part of yarn2nix so until we get rid of yarn2nix it'll still be around (but we can maybe do a tree-wide change and remove the top-level attr for it)

I'll think about it and open a tracking issue for doing that at some point (I really just need to make a node project board tbh)
