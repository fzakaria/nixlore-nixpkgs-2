From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Fri, 27 May 2022 09:46:06 +0000
Message-ID: <125354.c1139459085@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-1139459085
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 22.05, even with the workaround I posted, it now fails with:

```
Failed to apply '/nix/store/fg6al7jd2l69jy8glphbl6h9cy4za661-raspberrypi-firmware-1.20220331/share/raspberrypi/boot/overlays/rpi-poe.dtbo': FDT_ERR_NOTFOUND
```
