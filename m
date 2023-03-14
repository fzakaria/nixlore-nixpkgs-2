From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Tue, 14 Mar 2023 23:55:41 +0000
Message-ID: <221229.c1469019128@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1469019128
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Syncing doesn't work, returning a network error ("⁨error sending request for url (): error trying to connect: invalid URL, scheme is not http⁩", like it's using empty string for the sync server), and I'm really not sure why.

I'm using my own anki server and setting the `SYNC_ENDPOINT="https://xyz.tld/sync/"` env var manually when running the client, you can perhaps give that a spin. The default seems to be `https://sync.ankiweb.net/sync/`

with that said -- awesome work. I agree not using pyoxidizer makes more sense for nixos, and I'll try to get my sync server working with this (been using the pip version as the ankisyncd in nixpkgs is too old and updating it requires a new anki...) when I find the time to try :)
