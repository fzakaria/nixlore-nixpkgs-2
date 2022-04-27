From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: update ruby version
Date: Wed, 27 Apr 2022 20:47:44 +0000
Message-ID: <170644.c1111468850@nixpkgs.nixlore.dev>
In-Reply-To: <170644@nixpkgs.nixlore.dev>
References: <170644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170644#issuecomment-1111468850
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mastodon and ruby don't get updated that often. Even if ruby is updated, mastodon will still continue to work on the server. Сan fix the warning output the next time you update mastodon.
https://github.com/mastodon/mastodon/pull/18028 - I have adapted this patch. It doesn't work with use fetchpatch.

> I always ignored the error and figured, that there won't come too much bad stuff from it?

Might be worth asking the developers.
