From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kresd service: switch .listenDoH to new implementation
Date: Tue, 24 Nov 2020 15:05:24 +0000
Message-ID: <103633.c733032368@nixpkgs.nixlore.dev>
In-Reply-To: <103633@nixpkgs.nixlore.dev>
References: <103633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103633#issuecomment-733032368
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `doh2` can only do DoH, no other HTTP stuff.  It's possible to use `doh2` for DoH and additionally `http` module on some other IP-port combinations (to serve whatever... probably not hard).
