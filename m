From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Thu, 17 Jul 2025 19:47:41 +0000
Message-ID: <198130.c3085277173@nixpkgs.nixlore.dev>
In-Reply-To: <198130@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#issuecomment-3085277173
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tested a modified version of this PR on our Mastodon server, it works without problems so far.
> My goal was to stick as close to the [upstream nginx config](https://github.com/mastodon/mastodon/blob/v4.4.1/dist/nginx.conf) as possible. It's possible that goal does not align with what's planned in this PR.
> [Izorkin/nixpkgs@update-mastodon-nginx...teutat3s:mastodon-nginx-config](https://github.com/Izorkin/nixpkgs/compare/update-mastodon-nginx...teutat3s:mastodon-nginx-config)

I made a few mistakes when updating the Nginx config for Mastodon, fixes in next PR - https://github.com/mastodon/mastodon/pull/19644

This PR contains the latest fixes.
