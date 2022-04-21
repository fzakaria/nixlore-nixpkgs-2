From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snes9x: init at 1.61
Date: Thu, 21 Apr 2022 13:35:29 +0000
Message-ID: <169366.c1105215295@nixpkgs.nixlore.dev>
In-Reply-To: <169366@nixpkgs.nixlore.dev>
References: <169366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169366#issuecomment-1105215295
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My rationale is: 

The titles of PRs in nixpkgs are usually like one of these

- `funny: init at X.Y.Z`
- `funny: X.Y.Z -> A.B.C`
- `funny: add M dependency`
- `funny: add option`
- `funny: remove`
- and a whole lot of others

The idea of a `funny: init at X.Y.Z` tells us that this commit is including something that never existed before.

But it does not apply here - `snes9x` already exists in Nixpkgs. (Indeed my reaction was "_what? snes9x was not in nixpkgs already??_")

Okay, we call it `snes9x-gtk` , _however_ this is because of an old, [parallel fork](https://code.google.com/archive/p/snes9x-gtk/) that is now integrated to the main project.
