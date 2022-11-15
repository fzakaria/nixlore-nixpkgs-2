From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 3.5.3 -> 4.0.2
Date: Tue, 15 Nov 2022 12:07:43 +0000
Message-ID: <199869.c1315220782@nixpkgs.nixlore.dev>
In-Reply-To: <199869@nixpkgs.nixlore.dev>
References: <199869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199869#issuecomment-1315220782
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be too much work to have `mastodon_3` on version 3.5.5 in parallel? So people could downgrade or delay upgrade easily?

I'd rather not maintain a second release, as I don't see the benefit. The way I see it nobody wants to run the old version for a long time, but only may want to delay the release a bit? This is much more easiliy achieveable by using a Nixpkgs pin (e.g. as a flake input) and then overriding mastodon in an overlay.
