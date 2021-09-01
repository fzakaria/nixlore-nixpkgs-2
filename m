From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config: enable networkmanager by default when wifi cards are found
Date: Wed, 01 Sep 2021 08:39:21 +0000
Message-ID: <136360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136360
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be a common problem to forget to enable wifi on a new installation, even now that we call it out in the docs (#74839).

It would probably be a nicer experience if we enabled `networking.networkmanager.enable` default when a wifi card is detected.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136360
