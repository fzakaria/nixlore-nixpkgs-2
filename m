From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kresd service: switch .listenDoH to new implementation
Date: Tue, 24 Nov 2020 15:08:11 +0000
Message-ID: <103633.c733034281@nixpkgs.nixlore.dev>
In-Reply-To: <103633@nixpkgs.nixlore.dev>
References: <103633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103633#issuecomment-733034281
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, `doh2` can only do DoH, no other HTTP stuff. It's possible to use `doh2` for DoH and additionally `http` module on some other IP-port combinations (to serve whatever... probably not hard).

Different port won't work. Doh2 needs to be on port 443 because this where clients try to reach it.
