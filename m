From: "rjpcasalino" <rjpcasalino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ can't boot with latest kernel 5.7.19
Date: Wed, 18 Nov 2020 19:07:35 +0000
Message-ID: <97064.c729892281@nixpkgs.nixlore.dev>
In-Reply-To: <97064@nixpkgs.nixlore.dev>
References: <97064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97064#issuecomment-729892281
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

confirming that `boot.kernelPackages = pkgs.linuxPackages_5_4` helped me work around this issue whereas the wiki still mentions: `boot.kernelPackages = pkgs.linuxPackages;`. I'm on a Pi 3. My machine would hang on 
`Starting kernel ...`
