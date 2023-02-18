From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 11.5.8 -> 12.0.3
Date: Sat, 18 Feb 2023 16:06:55 +0000
Message-ID: <205463.c1435707202@nixpkgs.nixlore.dev>
In-Reply-To: <205463@nixpkgs.nixlore.dev>
References: <205463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205463#issuecomment-1435707202
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Rebased to latest `master`
* Bump version to 12.0.3

The problem with `network.proxy.socks` is still there. I don't know how to fix it.

I use this version for some time now and on every start fix `network.proxy.socks` in `about:config` by hand. Should this PR be merged regardless the issue in order to not use the outdated/insecure TBB and request from users to fix the `network.proxy.socks` setting, like I do?

Or should the TBB package be marked as broken or insecure instead?
