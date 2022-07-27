From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nettle: 3.7.3 -> 3.8
Date: Wed, 27 Jul 2022 00:51:14 +0000
Message-ID: <182810.c1196149293@nixpkgs.nixlore.dev>
In-Reply-To: <182810@nixpkgs.nixlore.dev>
References: <182810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182810#issuecomment-1196149293
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built nettle and downstream depender dnsmasq on x86_64-darwin by cherry-picking this back to master to avoid the stdenv rebuild.

Re: backporting, this PR seems like fair game for backporting if it doesn't cause any regressions, but it may be more trouble than it's worth. I usually have a better experience sticking to unstable on exotic systems.
