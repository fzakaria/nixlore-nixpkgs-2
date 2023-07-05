From: "nothingmuch" <nothingmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clevis needs options for initrd
Date: Wed, 05 Jul 2023 15:44:40 +0000
Message-ID: <121636.c1622029884@nixpkgs.nixlore.dev>
In-Reply-To: <121636@nixpkgs.nixlore.dev>
References: <121636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121636#issuecomment-1622029884
X-GitHub-Login: nothingmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There must be a better way. Any ideas? @nothingmuch

Incidentally just yesterday I started working on this again, I think the right approach is to extend cryptsetup-askpass itself so that it is aware of clevis.

BTW, tang also changed and now listens on port 9090 by default, so that the socat stuff is no longer required for testing.
