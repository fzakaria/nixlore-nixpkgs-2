From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootTools: add man pages
Date: Wed, 02 Aug 2023 03:32:16 +0000
Message-ID: <218561.c1661437366@nixpkgs.nixlore.dev>
In-Reply-To: <218561@nixpkgs.nixlore.dev>
References: <218561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218561#issuecomment-1661437366
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should target `staging`, per the number of Linux rebuilds. Other then that I tested some rebuilds and it seems good and I tested the output structure and it seems good.

Oh, that's because of the addition to the buildUBoot thing. I didn't have that originally, but needed to add it to get the man page installation function. Annoying; I wish that we had ca-derivations. Will change the branch.
