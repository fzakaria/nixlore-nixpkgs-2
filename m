From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/wireless: add options for better roaming
Date: Mon, 05 Apr 2021 10:52:05 +0000
Message-ID: <118583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118583
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-812991613

- Generate a prettier configuration file

- Add an option to automatically launch a scan when the
signal of the current network is low

- Enable 802.11r (fast access point transition) by default for all
protected networks

###### Things done

- [x] Tested 802.11r with two openwrt aps (hostapd says `WPA: FT authentication already completed - do not start 4-way handshake`)
- [x] Tested wpa_supplicant runs
- [x] Tested `userControlled.enable` works
- [x] Built manual
- [x] Tested multiple interfaces
- [x] Tested resuming from sleep with multiple interfaces
- [x] Built and booted iso_minimal    
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118583
base-commit: 5d7bda188b06960235d1b2a82ccf7e3e798ab5f7
