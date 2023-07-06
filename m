From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.typeguard: 2.13.30 -> 4.0.0
Date: Thu, 06 Jul 2023 16:07:47 +0000
Message-ID: <241118.c1623938251@nixpkgs.nixlore.dev>
In-Reply-To: <241118@nixpkgs.nixlore.dev>
References: <241118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241118#issuecomment-1623938251
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked on this, too. I found that (at least) `deal` in its current upstream version is incompatible with `typeguard` 4 but is ok with `typeguard` 3. This also introduces a bunch of backward incompatible changes. I guess there is no good way to test this but to let hydra build it in staging and see what else needs to be fixed afterwards
