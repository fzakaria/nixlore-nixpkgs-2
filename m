From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Sat, 14 Nov 2020 01:12:11 +0000
Message-ID: <103746.c727107046@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-727107046
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some possibly relevant config. If a maintainer things seeing my whole config might be useful email me.

```nix
		services.xserver = {
			enable = true;
			displayManager = {
				gdm.enable = true;
				gdm.nvidiaWayland = true;
				autoLogin = {
					enable = true;
					user = "kevincox";
				};
			};
			desktopManager.gnome3.enable = true;
		};
```
