From: "reversebeginner" <reversebeginner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable either wpa_suplicant or networkmanager on nixos-generate-config by defauly
Date: Fri, 10 Jun 2022 09:40:59 +0000
Message-ID: <177156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177156
X-GitHub-Login: reversebeginner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When install the NixOS, I think its a nice to have the ability to only run the command `nixos-generate-config` and `nixos-install` command without touching the `configuration.nix`.

I know there's a comment that point out in the `configuration.nix` to choose either `wpa_supplicant` or `networkmanager`. Most of the time when I install NixOS, i just modify `configuration.nix` only to enable them and then after rebooting, clone my nixos config from github and apply them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177156
