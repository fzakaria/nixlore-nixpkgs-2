From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Name initrd-secrets by system, not by initrd
Date: Sat, 21 Jan 2023 17:21:33 +0000
Message-ID: <209156.c1399292812@nixpkgs.nixlore.dev>
In-Reply-To: <209156@nixpkgs.nixlore.dev>
References: <209156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209156#issuecomment-1399292812
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Rebased and per @rnhmjoj's comment, introduced `virtualisation.persistBootDevice` used to control the disk persistence, leaving the default as false.
