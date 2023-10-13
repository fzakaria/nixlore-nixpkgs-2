From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tor-browser: 12.5.6 -> 13.0
Date: Fri, 13 Oct 2023 09:09:03 +0000
Message-ID: <256934.c1761178997@nixpkgs.nixlore.dev>
In-Reply-To: <256934@nixpkgs.nixlore.dev>
References: <256934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256934#issuecomment-1761178997
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seemed that `network.proxy.socks` remained `file:///run/user/1000/Tor/socks.socket` after removing that option, even after resetting that value in `about:config` and restarting the browser.

I've reset some other related values in `about:config` and now it gets set to `file:///run/user/1000/Tor-5/socks.socket`, though.
