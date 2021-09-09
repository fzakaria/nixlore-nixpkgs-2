From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.wireless and services.hostapd should conflict?
Date: Thu, 09 Sep 2021 20:14:39 +0000
Message-ID: <137221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137221
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enabling services.wireless and services.hostapd at the same time causes them to fight over the device, predictably. 

Maybe the modules could throw an error if they're both enabled for the same device?

It seems wpa_supplicant scans for all wireless interfaces by default so the device isn't explicit in the config, but then I guess hostapd on any interface should conflict.

I'm pretty new to nix - if this doesn't make any sense let me know :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137221
