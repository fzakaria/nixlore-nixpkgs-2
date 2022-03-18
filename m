From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Fri, 18 Mar 2022 09:31:54 +0000
Message-ID: <155044.c1072233455@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1072233455
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In conclusion the xserver configuration passed trough the display-manager.service is ignored! So the problem is not with xfig, but with the xserver systemd configuration.

But that's the only configuration file! I don't think the display manager is ignoring it: nothing else would work without it.

You could try using another display manager or `startx` to test this, but I'm pretty sure this is not the issue.
