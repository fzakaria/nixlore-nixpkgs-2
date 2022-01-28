From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: Disable pkexec by default
Date: Fri, 28 Jan 2022 14:05:02 +0000
Message-ID: <157120.c1024254516@nixpkgs.nixlore.dev>
In-Reply-To: <157120@nixpkgs.nixlore.dev>
References: <157120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157120#issuecomment-1024254516
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Off the top of my head, this is used by:

- `xorg.xf86videointel` to control backlight (if `xf86-video-intel-backlight-helper` is not setuid) 
- `programs.gamemode`
- probably lots of GUI stuff from GNOME and KDE.
