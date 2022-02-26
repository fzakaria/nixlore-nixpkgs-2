From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use redis.servers
Date: Sat, 26 Feb 2022 15:01:57 +0000
Message-ID: <160913.c1052170609@nixpkgs.nixlore.dev>
In-Reply-To: <160913@nixpkgs.nixlore.dev>
References: <160913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160913#issuecomment-1052170609
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or add options `copiedRedisRoRewRocation = false;` with instructions for migrating the database, and adding assertions. To update system, need to copy the database to a new location and add parameter `copiedRedisRoRewRocation = true;`
