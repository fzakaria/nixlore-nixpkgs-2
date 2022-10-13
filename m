From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Thu, 13 Oct 2022 07:55:12 +0000
Message-ID: <191357.c1277187646@nixpkgs.nixlore.dev>
In-Reply-To: <191357@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#issuecomment-1277187646
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used `linuxPackages_rpi4` as recommended in https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi_4. I didn't look into switching to 6.0 there.
CMA is set to 512M by https://github.com/NixOS/nixos-hardware/blob/master/raspberry-pi/4/modesetting.nix - I tried setting it to 2G, but that didn't work.
