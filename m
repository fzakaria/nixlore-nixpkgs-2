From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-manager is severly out of date / unmaintained in nixpkgs
Date: Wed, 26 Oct 2022 13:34:15 +0000
Message-ID: <197907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197907
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since home-manager is quite outdated in nixpkgs, it is currently affected by https://github.com/nix-community/home-manager/issues/3342, meaning building a home-manager switch will plainly not work currently if the home-manager modules are taken from nixpkgs (by importing `pkgs.home-manager.src + "/nixos"`).

We should either make an effort to keep home-manager up to date or remove it altogether. The lack of home-manager updates in nixpkgs seems to indicate to me that most people either have a dedicated `home-manager` channel or use flakes to get home-manager. 

I don't use home-manager myself, so it'd be great if an actual home-manager user could step up for this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197907
