From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Thu, 01 Dec 2022 13:03:59 +0000
Message-ID: <201859.c1333734863@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1333734863
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Red Hat, around 2020 I think. The strategy was:

Ok, fair enough. I still would like to see us to have a better deprecation plan than just breaking all packages in `unstable` right now. Specially considering they seem to be popular packages.

Can we have an issue with a proper timeline marking all maintainers of the broken packages first and give a reasonable time for the maintainers to fix them? It doesn't need to be too much, maybe 3~5 months (just because we are in the end of year right now, so I assume people will want to enjoy the holiday season). This should still give enough time to merge this PR before the 23.05 release.
