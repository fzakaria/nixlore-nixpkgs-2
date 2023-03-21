From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Tue, 21 Mar 2023 12:23:14 +0000
Message-ID: <222236.c1477747427@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1477747427
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixos-generate-config used to enable the option unconditionally for displays with width of more than 1920 pixels, so we ended up applying those settings to pretty much all ultrawides, 27" 1440p displays and god knows what else.

OK, *that* is incredibly cursed, since the resolution alone isn't enough to know anything about pixel density.

> The console font and the systemd-boot settings may change slightly, but that's not really an issue IMO.

Agreed, but it should probably be documented, if only because a working (and legible) console during boot is a must, so users may end up having to look for what changed.

> That said, I would like to eventually remove the alias entirely, but we can't do that right now as things like nixos-hardware set it.

Agreed.  :+1: 


Would you like me to have a stab at the documentation changes etc?
Should I set them to you as a patch file, or as a PR to your branch?
