From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Wed, 01 Feb 2023 04:05:35 +0000
Message-ID: <207552.c1411433834@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1411433834
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

amdgpu seems to drop the card into a weird state on shutdown sometimes @Slabity, 
I've got it to work (when it stops working) by turning off my computer, flipping the power supply off (or removing the cord)
and pressing the power button a few times to drain the motherboard caps of power, then turning everything back on
