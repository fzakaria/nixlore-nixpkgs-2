From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: 1.30.4 -> 1.32.4
Date: Mon, 12 Jul 2021 15:48:37 +0000
Message-ID: <127461.c878390443@nixpkgs.nixlore.dev>
In-Reply-To: <127461@nixpkgs.nixlore.dev>
References: <127461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127461#issuecomment-878390443
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't disagree there, it would be best to fix this upstream.

However I don't feel comfortable pushing a change from gnutls to nss myself. Debian/Ubuntu and Fedora all build with gnutls instead, and I don't have enough experience or knowledge here to just casually push this change through - though I'd love to actually know what the potential side effects of this change are, if any.
