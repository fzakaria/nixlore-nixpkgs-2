From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iso_gnome closure increased by almost 1G and output size by 200M
Date: Sun, 11 Sep 2022 12:33:51 +0000
Message-ID: <172639.c1242955247@nixpkgs.nixlore.dev>
In-Reply-To: <172639@nixpkgs.nixlore.dev>
References: <172639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172639#issuecomment-1242955247
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YoshiRulz I doubt those will reduce this size more than 100 MB.

Also the upcoming [GNOME 43](https://github.com/NixOS/nixpkgs/pull/182618) will bring in ~~two~~ (hopefully just) one extra webkitgtk copy since we are in the middle of GTK 4 and libsoup 3 migration.
