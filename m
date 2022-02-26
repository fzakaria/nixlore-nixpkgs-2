From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use redis.servers
Date: Sat, 26 Feb 2022 14:00:53 +0000
Message-ID: <160913.c1052134146@nixpkgs.nixlore.dev>
In-Reply-To: <160913@nixpkgs.nixlore.dev>
References: <160913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160913#issuecomment-1052134146
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe should rename it to `services.redis.servers.mastodon-${cfg.localDomain}`?

I don't think it's a good idea. At no other place we support running multiple mastodon instances on the same host. So the benefit would be very limited. And it would require migration wher changing the domain name of the instance.
