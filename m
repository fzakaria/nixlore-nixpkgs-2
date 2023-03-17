From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to open
Date: Fri, 17 Mar 2023 18:17:06 +0000
Message-ID: <221698.c1474229895@nixpkgs.nixlore.dev>
In-Reply-To: <221698@nixpkgs.nixlore.dev>
References: <221698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221698#issuecomment-1474229895
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked in /etc/X11/xorg.conf.d/, I don't have anything like that. I didn't enable it manually for sure. Also vkmark runs fine, which it shoudn't if 10-bit color depth was enabled as per https://linuxreviews.org/HOWTO_enable_10-bit_color_on_Linux

Also,
```
[:~] % nixos-option services.xserver.defaultDepth
Value:
0

Default:
0
```
