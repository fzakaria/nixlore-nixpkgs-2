From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: Automatic db backup service
Date: Mon, 21 Nov 2022 16:09:47 +0000
Message-ID: <202180.c1322297074@nixpkgs.nixlore.dev>
In-Reply-To: <202180@nixpkgs.nixlore.dev>
References: <202180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202180#issuecomment-1322297074
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's ok to loose those, right? This is stuff like trending hashtags and so on, I think.

https://docs.joinmastodon.org/admin/backups/#failure
```
Losing the Redis database is almost harmless: The only irrecoverable data will be the contents of the Sidekiq
queues and scheduled retries of previously failed jobs. The home and list feeds are stored in Redis, but can be
regenerated with tootctl.
```
