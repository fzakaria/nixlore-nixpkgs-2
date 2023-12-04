From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn3 won't work with glib:2-2.76 or superior
Date: Mon, 04 Dec 2023 17:55:52 +0000
Message-ID: <235986.c1839176148@nixpkgs.nixlore.dev>
In-Reply-To: <235986@nixpkgs.nixlore.dev>
References: <235986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235986#issuecomment-1839176148
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I have spent time working on this, and I unfortunately couldn't figure out the intricacies of the build process of `glib` in Nixpkgs. No matter how much I tried, I just wasn't able to make `openvpn3` actually depend on the old `glib`: for some reason it always prefers the newer one, even if its dependencies use the old one correctly.
