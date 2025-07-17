From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Thu, 17 Jul 2025 19:17:56 +0000
Message-ID: <198130.c3085196598@nixpkgs.nixlore.dev>
In-Reply-To: <198130@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#issuecomment-3085196598
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested a modified version of this PR on our Mastodon server, it works without problems so far.
My goal was to stick as close to the [upstream nginx config](https://github.com/mastodon/mastodon/blob/v4.4.1/dist/nginx.conf) as possible. It's possible that goal does not align with what's planned in this PR.
https://github.com/Izorkin/nixpkgs/compare/update-mastodon-nginx...teutat3s:mastodon-nginx-config

EDIT: Feel free to cherry-pick my changes.
