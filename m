From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't recompile xmonad.
Date: Wed, 25 Aug 2021 07:47:11 +0000
Message-ID: <133455.c905265158@nixpkgs.nixlore.dev>
In-Reply-To: <133455@nixpkgs.nixlore.dev>
References: <133455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133455#issuecomment-905265158
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the options in `services.xserver.windowManager.xmonad` like `enableContribAndExtras` and `extraPackages` are only relevant if you also use `services.xserver.windowManager.xmonad.config` and put your xmonad configuration into the *.nix file like that.
If you do the old-school recompile xmonad-in-your-home-directory approach (like you would on any other linux distro), then you don't need these options. You will only need `enable = true`.
