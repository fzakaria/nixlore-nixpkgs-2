From: "jpdoyle" <jpdoyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable is blocked because of failing luks-format1 test
Date: Sat, 29 Aug 2020 01:45:05 +0000
Message-ID: <96479.c683216279@nixpkgs.nixlore.dev>
In-Reply-To: <96479@nixpkgs.nixlore.dev>
References: <96479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-683216279
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/b843475bdd3087066eacc5e1c2d055afcd12c566/nixos/modules/installer/tools/nixos-generate-config.pl#L466 appears to be the snippet that generates that bit of config.

I'm not familiar with how that part of sysfs enumerates, but it seems like something that might be different when luks doesn't have udev
