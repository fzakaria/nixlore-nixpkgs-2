From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] [RFT] nixos/pipewire: default to wireplumber
Date: Mon, 14 Feb 2022 14:19:41 +0000
Message-ID: <159546.c1039141134@nixpkgs.nixlore.dev>
In-Reply-To: <159546@nixpkgs.nixlore.dev>
References: <159546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159546#issuecomment-1039141134
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, some more testing results: I've been trying to break my Pipewire + Wireplumber setup very hard for a few days now, and it has held up impressively well.

Here's the setup:
- integrated Realtek ALC1220 sound chip 
- external Creative X3 DAC (USB)
- three AMD GPU HDMI/DP outputs:
  - LG 27GL850 monitor (DP 1.4)
  - BenQ BL2411PT monitor (DP 1.2)
  - LG OLED65CX TV (HDMI 2.1)
- Broadcom Bluetooth 5.0 dongle
  - Sony WH-1000XM3 headphones (LDAC, AptX, AAC)
  - old Xiaomi Bluetooth earphones (mSBC)
- PS5 controller audio jack output
- HyperX SoloCast mic (USB)
- noname Aliexpress HDMI capture card (USB)

Pretty much any combination of those inputs and outputs I've thrown at it was handled correctly, including running literally all of them at the same time.
