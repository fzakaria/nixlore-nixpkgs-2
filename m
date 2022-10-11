From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] nixosTests: avoid some broken ones, fix some others
Date: Tue, 11 Oct 2022 09:43:27 +0000
Message-ID: <195505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195505
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been gathering those that spend lots of time on Hydra, especially when they tend to delay channels (because we're [waiting](https://nixos.wiki/wiki/Nix_channels#Success_Conditions) for **all** builds to finish).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/195505
base-commit: a885b62d4109932e8498c4bccbcdb25b1815a943
