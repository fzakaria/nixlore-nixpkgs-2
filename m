From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Wed, 04 Oct 2023 23:35:34 +0000
Message-ID: <258812.r1658629866@nixpkgs.nixlore.dev>
In-Reply-To: <258812@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#pullrequestreview-1658629866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

My proposal instead:
- build qemu without gtkSupport or sdlSupport

I also think you are trying to avoid qtbase which seems to be broken because the override seems to be incorrect.
