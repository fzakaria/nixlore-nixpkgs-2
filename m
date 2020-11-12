From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: rewrite using fhs-user-env approach
Date: Thu, 12 Nov 2020 07:44:27 +0000
Message-ID: <103156.c725901476@nixpkgs.nixlore.dev>
In-Reply-To: <103156@nixpkgs.nixlore.dev>
References: <103156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103156#issuecomment-725901476
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I support naming the this package differently, but I recommend keeping `tor-browser-bundle-bin` marked broken, since although its binary is reproducible, its behavior and state is not at all (mission-critical addons randomly disabled / crashing).

In general few distributions package Tor Browser itself; some package [torbrowser-launcher](https://packages.debian.org/search?suite=default&section=all&arch=any&searchon=names&keywords=torbrowser) instead, which does a similar job as this package - initially downloading tbb.

I would name this package `tor-browser-installer`.
