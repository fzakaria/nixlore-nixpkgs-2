From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkd.privacy test broken by systemd 247 upgrade
Date: Wed, 23 Dec 2020 13:37:17 +0000
Message-ID: <106858.c750303866@nixpkgs.nixlore.dev>
In-Reply-To: <106858@nixpkgs.nixlore.dev>
References: <106858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106858#issuecomment-750303866
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm.. I'd prefer for it to be reverted once fixed: it's a small addition but it's easier to overlook in case `tempAddress` would have to be updated, say in future kernel update.
