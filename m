From: "micaplush" <micaplush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-22.05] nixos/qemu-vm: allow custom partition- and filesystem layouts
Date: Wed, 21 Sep 2022 14:51:32 +0000
Message-ID: <180310.c1253825531@nixpkgs.nixlore.dev>
In-Reply-To: <180310@nixpkgs.nixlore.dev>
References: <180310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180310#issuecomment-1253825531
X-GitHub-Login: micaplush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I totally forgot about this PR, sorry about that! The only breakage I've noticed that might be related to this was that fixed in #189935. So I suppose we should wait until that PR is merged into unstable. For the backport, should I pick the changes from that PR into this backport PR so that we can backport the fix right away or is it not that critical?
