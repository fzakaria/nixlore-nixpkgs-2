From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python310Packages.cleo: 1.0.0a5 -> 2.0.1
Date: Mon, 28 Nov 2022 16:12:11 +0000
Message-ID: <203396.c1329362168@nixpkgs.nixlore.dev>
In-Reply-To: <203396@nixpkgs.nixlore.dev>
References: <203396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203396#issuecomment-1329362168
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of `python310Packages.poetry` people should really be using `python310Packages.poetry-core` so it's fine if that breaks.

> At least for the backports will probably need to apply the patch to limit the potential breakages.

Agreed.

@abbradar `poetry` as packaged by poetry2nix is also affected by this CVE. Please fix.
