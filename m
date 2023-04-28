From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B is missing wlan0 interface
Date: Fri, 28 Apr 2023 20:43:32 +0000
Message-ID: <115652.c1528072822@nixpkgs.nixlore.dev>
In-Reply-To: <115652@nixpkgs.nixlore.dev>
References: <115652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115652#issuecomment-1528072822
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue still appears on `rpi3` kernel, with all combinations of `enableRedistributableFirmware` and `raspberrypiWirelessFirmware`. WiFi seems to work on mainline, but I personally won't use it because that's incompatible with the 7" display

Identical situation between `release-22.11` and `master`
