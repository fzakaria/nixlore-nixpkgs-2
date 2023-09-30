From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: reenable pytest-xdist
Date: Sat, 30 Sep 2023 01:48:40 +0000
Message-ID: <258122.c1741624630@nixpkgs.nixlore.dev>
In-Reply-To: <258122@nixpkgs.nixlore.dev>
References: <258122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258122#issuecomment-1741624630
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even without pytest-xdist I'm still seeing memory usage peak above 10 GB. Also, yet another crash on my Ryzen 5600 CPU, yet again in some sparse test scenario.

Huh weird, well it works fine on nixpkgs-upkeep. Not totally sure why, maybe swap?
