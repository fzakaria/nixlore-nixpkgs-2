From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitimage: 0.18.3 -> 0.19.3 + broken packages
Date: Fri, 19 Aug 2022 17:26:13 +0000
Message-ID: <181972.r1079139978@nixpkgs.nixlore.dev>
In-Reply-To: <181972@nixpkgs.nixlore.dev>
References: <181972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181972#pullrequestreview-1079139978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If any of those packages end up in a python env where the other scikitimage exists, then the build will fall apart which we usually try very hard to avoid. I am not sure if we want to proceed this route. Do we have any alternative or patches we could fetch instead?
