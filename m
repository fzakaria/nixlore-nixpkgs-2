From: "cyber-murmel" <cyber-murmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B is missing wlan0 interface
Date: Sat, 26 Mar 2022 16:05:34 +0000
Message-ID: <115652.c1079723237@nixpkgs.nixlore.dev>
In-Reply-To: <115652@nixpkgs.nixlore.dev>
References: <115652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115652#issuecomment-1079723237
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also relevant for Raspberry Pi Zero W
Got wlan0 to show up with
```
  hardware.enableRedistributableFirmware = pkgs.lib.mkForce false;
  hardware.firmware = with pkgs; [
    raspberrypiWirelessFirmware
  ];
```
