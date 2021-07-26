From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Mon, 26 Jul 2021 03:13:42 +0000
Message-ID: <126141.c886339211@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-886339211
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And to be complete, here's the repro I was working on, sorry it's not user friendly and a mess:

 - https://github.com/samueldr-wip/ugly-126141-repro

This verified that reverting to 2.3.11 (https://github.com/NixOS/nixpkgs/commit/f28671fa56f7bfaef616c4a66f5377ebfb162069) indeed directly returns to a working installer image.

It should also be usable to validate a future fix fixes the issue. Since reverting is not the actual final fix.
