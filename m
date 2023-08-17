From: "erinstaugaard" <erinstaugaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Copy the active channels from iso enviorment during nixos-install
Date: Thu, 17 Aug 2023 18:09:53 +0000
Message-ID: <249785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249785
X-GitHub-Login: erinstaugaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If any additional channels (in this case, home-manager) are added during installation (before running nixos-install) nixos-install doesn't subscribe to those channels in the installation. Sorry if an issue for this already exists... I couldn't find one after a brief search. Anyways it might be helpful to do this to make automatically subscribing to channels during installation easier.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249785
