From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aspino, avy, glucose: fix build
Date: Tue, 01 Nov 2022 03:41:03 +0000
Message-ID: <198871.c1297982922@nixpkgs.nixlore.dev>
In-Reply-To: <198871@nixpkgs.nixlore.dev>
References: <198871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198871#issuecomment-1297982922
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for working on fixing this package.

Is it possible to create a PR in [upstream](https://github.com/alviano/aspino) and pull this in using `fetchpatch`? There is a chance it will be merged and, even if not, could serve to add more information about why this fixes the build.

Separately, would it be possible to check of both `badPlatforms` and `broken` attribute can be removed (which can be tested via `ofborg`)?
