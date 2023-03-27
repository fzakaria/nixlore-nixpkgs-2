From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: add option to disable starting graphical-session
Date: Mon, 27 Mar 2023 05:30:13 +0000
Message-ID: <218716.c1484520763@nixpkgs.nixlore.dev>
In-Reply-To: <218716@nixpkgs.nixlore.dev>
References: <218716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218716#issuecomment-1484520763
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I agree that there is probably some larger refactor to do maybe there would be some shorter term options for making this works without having to patch nixpkgs while a longer term option has been decided/developed?

Probably, I just have long-term concerns with this patch, it'd be a pity if this was the last word in wayland session support ;)

As long as there is a proper tracking ticket for the refactor somewhere, and there's some active work towards it, this patch shouldn't cause any issues, and will make running wayland much easier in the short term.
