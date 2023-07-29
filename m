From: "gp2112" <gp2112@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onionshare-gui: Missing Application Icon and QR Code Issue
Date: Sat, 29 Jul 2023 22:28:35 +0000
Message-ID: <245721.c1656934845@nixpkgs.nixlore.dev>
In-Reply-To: <245721@nixpkgs.nixlore.dev>
References: <245721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245721#issuecomment-1656934845
X-GitHub-Login: gp2112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  onionshare-gui package should appear in the application menu

Fixed in #245914.

>  the QR code feature should function correctly as intended.

This is actually an upstream problem. They have already fixed in a [commit](https://github.com/onionshare/onionshare/commit/70a703a98), but not released. Yet, I've added a patch in #246108 that fixes it too :)
