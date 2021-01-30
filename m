From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: add ubootNanoPCT4 for NanoPC-T4
Date: Sat, 30 Jan 2021 02:31:39 +0000
Message-ID: <111034.c770141383@nixpkgs.nixlore.dev>
In-Reply-To: <111034@nixpkgs.nixlore.dev>
References: <111034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111034#issuecomment-770141383
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have marked the previous discussion resolved. Here are the conclusions:

 - Booting strictly with mainline u-boot SPL seems to not work
 - Booting with u-boot SPL and only rockchip's DDR training (as with Rock64) seems to not work
 - Booting with proprietary DDR training and trustzone appears to work
