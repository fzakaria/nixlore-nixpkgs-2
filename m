From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: GameScope
Date: Sun, 10 Jul 2022 13:25:34 +0000
Message-ID: <162562.c1179728764@nixpkgs.nixlore.dev>
In-Reply-To: <162562@nixpkgs.nixlore.dev>
References: <162562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162562#issuecomment-1179728764
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried prepending games in steam with `gamescope -e --`, but as Atemu said, thy don't run, failing with that exact error.
So I've tried running the games without steam, by going to their directories and running `gamescope -- <game>`. That still didn't work (because of binary incompatibility), so I ran `gamescope -- steam-run <game>`, which actually works outside of steam, but still fails inside.

If anyone knows how to debug this, I'd be happy to help.
