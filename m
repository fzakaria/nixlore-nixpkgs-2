From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.hydra: 1.1.1 -> 1.2.0, python310Packages.omegaconf: 2.1.1 -> 2.2.2
Date: Mon, 18 Jul 2022 10:57:36 +0000
Message-ID: <181328.c1187067867@nixpkgs.nixlore.dev>
In-Reply-To: <181328@nixpkgs.nixlore.dev>
References: <181328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181328#issuecomment-1187067867
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably individual PRs should be "logically consistent", or at least not introduce breakage, especially since in this case it's just a question of pushing another commit to bump `antlr` (or use `antlr4_9` instead).

I added another python runtime for antlr4_9 and used this in the two other python modules instead of bumping the general antlr4 version
