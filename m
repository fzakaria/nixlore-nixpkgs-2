From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 3.4.6 -> 3.5.0
Date: Wed, 23 Mar 2022 11:00:37 +0000
Message-ID: <165036.c1076233981@nixpkgs.nixlore.dev>
In-Reply-To: <165036@nixpkgs.nixlore.dev>
References: <165036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165036#issuecomment-1076233981
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed add `Environment="LD_PRELOAD=libjemalloc.so" to `mastodon-sidekiq` and `mastodon-web` services.
See - https://github.com/mastodon/mastodon/commit/8af7f3b063a9d082b95e087bc7bf6feac7d13631
