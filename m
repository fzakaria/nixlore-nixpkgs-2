From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-network-ssh: fix test
Date: Tue, 03 Nov 2020 23:14:39 +0000
Message-ID: <102530.c721423468@nixpkgs.nixlore.dev>
In-Reply-To: <102530@nixpkgs.nixlore.dev>
References: <102530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102530#issuecomment-721423468
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably related to https://github.com/NixOS/nixpkgs/pull/99618 where I was trying to provide a mechanism to properly do it during bootloader install time (as that allows you to generate the key on the server/during install/…).
