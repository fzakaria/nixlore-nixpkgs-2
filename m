From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/system/boot/networkd: enable socket activation
Date: Sun, 14 Jun 2020 10:12:53 +0000
Message-ID: <89064.c643746003@nixpkgs.nixlore.dev>
In-Reply-To: <89064@nixpkgs.nixlore.dev>
References: <89064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89064#issuecomment-643746003
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this on top of latest master.

Indeed the same config changes were already done in https://github.com/NixOS/nixpkgs/pull/88158 - your PR made networkd socket-activated to be able to change the socket buffer size, https://github.com/NixOS/nixpkgs/pull/88158 did it to buffer netlink messages in early boot - so this PR only contains release notes explaining the change itself, and some guidelines on when an increase of the buffer size is needed.
