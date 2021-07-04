From: "jjthiessen" <jjthiessen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4B: u-boot gives up at first >2TB usb drive
Date: Sun, 04 Jul 2021 05:35:18 +0000
Message-ID: <127814.c873525652@nixpkgs.nixlore.dev>
In-Reply-To: <127814@nixpkgs.nixlore.dev>
References: <127814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127814#issuecomment-873525652
X-GitHub-Login: jjthiessen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fun fact: If I continue issuing `usb part` and `boot` commands in U-Boot, I get different invalid header signatures, but the first one (after a fresh boot) is always `0x5F6F727473696420`.
