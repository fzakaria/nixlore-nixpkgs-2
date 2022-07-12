From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krusader does not run, and does not run well...
Date: Tue, 12 Jul 2022 03:49:02 +0000
Message-ID: <178445.c1181282595@nixpkgs.nixlore.dev>
In-Reply-To: <178445@nixpkgs.nixlore.dev>
References: <178445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178445#issuecomment-1181282595
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should be part of a bigger package, and not be able to be installed alone…

It doesn’t declare all its dependencies, which it should. Running KDE applications on !NixOS isn’t very well tested which is why this has slipped through the cracks. We have issues with other applications as well (amarok comes to mind).
