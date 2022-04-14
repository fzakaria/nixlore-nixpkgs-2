From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{nbclient: 0.5.11 -> 0.6.2, nbconvert: 6.4.2 -> 6.5.0, bleach: 4.1.0 -> 5.0.0}
Date: Thu, 14 Apr 2022 06:27:21 +0000
Message-ID: <168473.c1098754593@nixpkgs.nixlore.dev>
In-Reply-To: <168473@nixpkgs.nixlore.dev>
References: <168473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168473#issuecomment-1098754593
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a regression in:
- zerobin (`ERROR: No matching distribution found for bleach<5,>=3.1.5`)

Building jupyterhub with this PR initially failed and succeeded after a rebeuild.

All other packages also fail on current master.
