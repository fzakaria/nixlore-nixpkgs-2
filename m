From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using Xorg + XFCE + xmodmap + .Xmodmap incurs constant Xserver load
Date: Wed, 03 Mar 2021 15:37:26 +0000
Message-ID: <114775.c789804901@nixpkgs.nixlore.dev>
In-Reply-To: <114775@nixpkgs.nixlore.dev>
References: <114775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114775#issuecomment-789804901
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about an issue with xmodmap, but I thought I'd point you to a recent xfce problem just in case:

When you did ```nixos-rebuild switch``` did you also upgrade xfce? If so, are you running into the [xfce4-power-manager issue](https://gitlab.xfce.org/xfce/xfce4-power-manager/-/issues/120), which I reported upstream? If so, see the linked NixOS xfce4-notifyd issue.
