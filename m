From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: add WebP support
Date: Sun, 12 Dec 2021 15:55:54 +0000
Message-ID: <150437.c991922532@nixpkgs.nixlore.dev>
In-Reply-To: <150437@nixpkgs.nixlore.dev>
References: <150437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150437#issuecomment-991922532
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I was trying to find out why WebP are not recognized in Qt applications. Both in #nheko:nheko.im and psi-dev@conference.jabber.ru I’ve been recommended to try this `qtimageformats` package. I tried it and it works:

- https://github.com/unclechu/nixos-config/commit/e5e0397c8d8e77727a98c0eeebf49e35544087b3
- https://github.com/unclechu/nixos-config/commit/c9e5e17198bc25aeccf43bd8d7621f6e8cb7e596
