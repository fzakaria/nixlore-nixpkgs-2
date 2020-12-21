From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-systemd: fix IPv6 privacy extensions
Date: Mon, 21 Dec 2020 20:49:47 +0000
Message-ID: <107061.c749189672@nixpkgs.nixlore.dev>
In-Reply-To: <107061@nixpkgs.nixlore.dev>
References: <107061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107061#issuecomment-749189672
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we please make sure that systemd 247.1 is in master before the channels are unblocked?

A down-side is that the lag is rather high &ndash; `nixos-unstable` channel is 12 days old at this moment (e9158eca70a) and it doesn't seem like we can manage to update it in the next couple days either. (unless breaking this "promise"... picking the fix to master would be easy)
