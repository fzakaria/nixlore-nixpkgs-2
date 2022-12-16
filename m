From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 11.5.8 -> 12.0.3
Date: Fri, 16 Dec 2022 23:41:57 +0000
Message-ID: <205463.c1355832566@nixpkgs.nixlore.dev>
In-Reply-To: <205463@nixpkgs.nixlore.dev>
References: <205463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205463#issuecomment-1355832566
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and updated to 12.0.1.

However, the "proxy error" right after startup persists. The current workaround is to set `network.proxy.socks` in `about:config` to the right path.
