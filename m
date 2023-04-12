From: "mabl" <mabl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtl8821cu does not build on nixos-22.11
Date: Wed, 12 Apr 2023 05:52:45 +0000
Message-ID: <225404.c1504695800@nixpkgs.nixlore.dev>
In-Reply-To: <225404@nixpkgs.nixlore.dev>
References: <225404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225404#issuecomment-1504695800
X-GitHub-Login: mabl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi [surfaceflinger](https://github.com/surfaceflinger),

yes, the default Linux kernel worked somewhat but is unstable and reported some failure to load eeprom data. As a result, I think that the regulatory locations are not properly set and some wireless channels were not detected.

I solved the issue by building against an older `linuxPackage` instead of `linuxPackages_latest`, which is fine for my current application. So feel free to close this issue if you feel that this is best.
