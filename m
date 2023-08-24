From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyerfa: Fix cross compilation
Date: Thu, 24 Aug 2023 11:47:57 +0000
Message-ID: <249111.c1691527766@nixpkgs.nixlore.dev>
In-Reply-To: <249111@nixpkgs.nixlore.dev>
References: <249111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249111#issuecomment-1691527766
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased the branch. Seems like #250209 added numpy already but it used `oldest-supported-numpy`, which did not work for cross compiling, so I switched it to regular numpy.

Not sure why the former was used and the PR did not clarify, but it seems like the other PR was built on darwin only, maybe that's why? Hopefully this change does not break the darwin build.
