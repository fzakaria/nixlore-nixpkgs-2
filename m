From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Fix incorrect upgrade to new `jsonStateLine`
Date: Mon, 06 Jul 2020 22:58:14 +0000
Message-ID: <92520.c654504668@nixpkgs.nixlore.dev>
In-Reply-To: <92520@nixpkgs.nixlore.dev>
References: <92520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92520#issuecomment-654504668
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The empty line is there on every NixOS host with Grub I have ;)

@petabyteboy Hmm, could you post `xxd /boot/grub/state` so we can be sure about the file content?
