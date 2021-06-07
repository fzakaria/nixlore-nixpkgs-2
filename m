From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: fix darwin build
Date: Mon, 07 Jun 2021 16:28:43 +0000
Message-ID: <126082.c856084141@nixpkgs.nixlore.dev>
In-Reply-To: <126082@nixpkgs.nixlore.dev>
References: <126082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126082#issuecomment-856084141
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes look good to me:

* As noted, keyboard input event don't work unless holding down `cmd`, which may be a webkitgtk issue
* It's a bit crash-ey for me, I can't use it more than 5 minutes without a crash, but that's probably an upstream issue
* It's still quite laggy
