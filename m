From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube: use redis.servers
Date: Thu, 19 May 2022 20:03:06 +0000
Message-ID: <173664.c1132144659@nixpkgs.nixlore.dev>
In-Reply-To: <173664@nixpkgs.nixlore.dev>
References: <173664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173664#issuecomment-1132144659
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My guess is that PeerTube doesn't store important data in the Redis database and creating a clean database during an upgrade won't affect how PeerTube works. The mastodon service does not use `stateVersion` either.

https://docs.joinpeertube.org/maintain-migration and https://docs.joinpeertube.org/contribute-architecture indicate that you're right.
