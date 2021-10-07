From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wakeonlan: switch to systemd.link and to nixos/networking
Date: Thu, 07 Oct 2021 14:39:06 +0000
Message-ID: <140779.c937858056@nixpkgs.nixlore.dev>
In-Reply-To: <140779@nixpkgs.nixlore.dev>
References: <140779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140779#issuecomment-937858056
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is CI complaining about the docs I wrote?

I think it's because you didn't generate the docbook sources from the markdown. You must run `nixos/doc/manual/md-to-db.sh` script and commit these changes as well.
