From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ryujinx: SDL motion input doesn't work
Date: Wed, 21 Jun 2023 15:29:10 +0000
Message-ID: <230927.c1601058946@nixpkgs.nixlore.dev>
In-Reply-To: <230927@nixpkgs.nixlore.dev>
References: <230927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230927#issuecomment-1601058946
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. `hid-nintendo` is included in the kernel since 5.16, you should not install it manually.
2. I'm not using joycond (among the things it does, is adding an udev rule to expose the IMU sensors.), I instead lazily put myself in the `input` group.
3. I don't want to sound offensive, but you are making noise (the evdev stuff is irrelevant to the issue). Ask help in their official Discord server https://discord.dolphin-emu.org/.
