From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HDMI display stucks on `Starting Kernel ...` on Raspberry Pi 3 Model B V1.2
Date: Sat, 19 Jun 2021 18:16:27 +0000
Message-ID: <104609.c864445050@nixpkgs.nixlore.dev>
In-Reply-To: <104609@nixpkgs.nixlore.dev>
References: <104609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104609#issuecomment-864445050
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinage404 You may be running into #97064 . See my comment above. You could try `boot.kernelPackages = pkgs.linuxPackages_5_4` or if you cannot boot the system to rebuild, try the ESP partition from the 21.05 release (https://github.com/NixOS/nixpkgs/issues/97064#issuecomment-758818947)
