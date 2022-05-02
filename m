From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify clients cannot find spotify daemon
Date: Mon, 02 May 2022 18:57:46 +0000
Message-ID: <171278.c1115248850@nixpkgs.nixlore.dev>
In-Reply-To: <171278@nixpkgs.nixlore.dev>
References: <171278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171278#issuecomment-1115248850
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit `~/.config/spotifyd/spotifyd.conf`

Perhaps you need to use [`services.spotifyd.settings`](https://search.nixos.org/options?channel=unstable&show=services.spotifyd.settings&from=0&size=50&sort=relevance&type=packages&query=spotifyd) rather than editing this file.
