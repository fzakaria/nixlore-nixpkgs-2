From: "zagy" <zagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openldap service startup fails on empty data directory
Date: Mon, 31 May 2021 08:38:55 +0000
Message-ID: <125050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125050
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In openldap preStart ldaptest is used to check the data directory (https://github.com/NixOS/nixpkgs/blob/6933d068c5d2fcff398e802f7c4e271bbdab6705/nixos/modules/services/databases/openldap.nix#L301). This fails when the directory is empty (e.g. on first start up). Once database is initialised the ldaptest passes. 

cc @dpausp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125050
