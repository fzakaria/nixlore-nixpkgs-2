From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Wed, 27 Apr 2022 13:36:09 +0000
Message-ID: <125354.c1111012706@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-1111012706
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mmm. I had a look to see if `fdtoverlay` had a verbose output that could help. It has a verbose flag but it does next to nothign

Chatting in the matrix there's a lot of stuff upstreamed into modern mainline like: https://github.com/torvalds/linux/blob/v5.15/drivers/pwm/pwm-raspberrypi-poe.c etc
but applying against that didn't work either :upside_down_face:
