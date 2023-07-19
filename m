From: "sheldonneuberger-sc" <sheldonneuberger-sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Wed, 19 Jul 2023 18:17:10 +0000
Message-ID: <160289.c1642543997@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-1642543997
X-GitHub-Login: sheldonneuberger-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, this was due to a bad routing configuration between T-mobile and Fastly CDN (which hosts cache.nixos.org), which was causing network traffic to cache.nixos.org to route from LAX to Argentina (traceroute indicated this). Fastly/tmobile fixed this specific routing table misconfiguration, but since then I've moved to my own substituter on cloudfront so I can't say whether the issue has occurred again.
