From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/system/boot/networkd: enable socket activation
Date: Mon, 01 Jun 2020 10:00:38 +0000
Message-ID: <89064.c636753727@nixpkgs.nixlore.dev>
In-Reply-To: <89064@nixpkgs.nixlore.dev>
References: <89064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89064#issuecomment-636753727
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will happily address all the review comments but I would like you both to reconsider merging these two PRs into one.

They both solve different issues and thus should *both* be accepted. We should try to avoid scope creep and keep things separated as they make logical sense (not purely by looking at the Diff but looking at the actual reasoning).

In contrast to #88158 this issue is *not* about early boot netlink messages or DBUS activation. It does something similar but with a different goal.
