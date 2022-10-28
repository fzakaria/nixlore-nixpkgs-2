From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Fri, 28 Oct 2022 12:21:55 +0000
Message-ID: <198130.c1294932636@nixpkgs.nixlore.dev>
In-Reply-To: <198130@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#issuecomment-1294932636
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
 - Small optimize nginx locations.
 - Added caching for all static files.
 - Changed handles 404 page.
 - Disable regex in locations.
 - Added proxy cache.

Based on this PR - https://github.com/mastodon/mastodon/pull/19438
Split PR into multiple commits?
