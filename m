From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B is missing wlan0 interface
Date: Wed, 09 Feb 2022 18:38:00 +0000
Message-ID: <115652.c1034075695@nixpkgs.nixlore.dev>
In-Reply-To: <115652@nixpkgs.nixlore.dev>
References: <115652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115652#issuecomment-1034075695
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avdv Using only `raspberrypiWirelessFirmware`also works.

```
hardware.enableRedistributableFirmware = false;
hardware.firmware = [ pkgs.raspberrypiWirelessFirmware];
```

I'm leaning towards removing `raspberrypiWirelessFirmware`from `enableRedistributableFirmware`as I don't see something not working with it.
