From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.1.6 -> 21.1.7
Date: Thu, 12 Aug 2021 12:32:22 +0000
Message-ID: <133617.c897600758@nixpkgs.nixlore.dev>
In-Reply-To: <133617@nixpkgs.nixlore.dev>
References: <133617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133617#issuecomment-897600758
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changelog](https://docs.mesa3d.org/relnotes/21.1.7.html) looks ok. I'm rebuilding my system for a quick test right now (only cherry-picked this commit, rather than all of staging), but I doubt that would reveal anything the nixos test won't.

Since `21.1.5..7` were all bugfix releases, I think a backport to 21.05 wouldn't be out of place (currently on `21.1.4` still), at least after those versions leave staging.
