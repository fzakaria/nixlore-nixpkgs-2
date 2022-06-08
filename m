From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nitter: use global redis
Date: Wed, 08 Jun 2022 19:17:51 +0000
Message-ID: <176258.c1150300925@nixpkgs.nixlore.dev>
In-Reply-To: <176258@nixpkgs.nixlore.dev>
References: <176258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176258#issuecomment-1150300925
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  We could reserve a specific port (services.redis.servers.nitter.port = 6380). Any thoughs?

This seems to be what's happening in other services:
https://github.com/NixOS/nixpkgs/blob/716d19e37546be55edf80dac559df10dcff4e64b/nixos/modules/services/misc/gitlab.nix#L965-L970

That being said, I don't think there's anything remotely sensitive in redis with nitter.
