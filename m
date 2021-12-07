From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add module for maddy
Date: Tue, 07 Dec 2021 17:36:58 +0000
Message-ID: <137260.c988134829@nixpkgs.nixlore.dev>
In-Reply-To: <137260@nixpkgs.nixlore.dev>
References: <137260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137260#issuecomment-988134829
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow I get a merge conflict wenn trying to pull this branch
```
git fetch onny maddy
git merge onny/maddy
```
```
[...]
Removing nixos/tests/run-in-machine.nix
CONFLICT (add/add): Merge conflict in nixos/tests/maddy.nix
Auto-merging nixos/tests/maddy.nix
Removing nixos/tests/lsd.nix
Removing nixos/tests/cifs-utils.nix
Removing nixos/tests/bat.nix
Removing nixos/tests/awscli.nix
Removing nixos/tests/ammonite.nix
Removing nixos/modules/services/networking/wicd.nix
Removing nixos/modules/services/networking/wakeonlan.nix
Removing nixos/modules/services/networking/kippo.nix
CONFLICT (add/add): Merge conflict in nixos/modules/services/mail/maddy.nix
Auto-merging nixos/modules/services/mail/maddy.nix
Removing nixos/modules/services/desktops/pipewire/bluez-hardware.conf.json
Auto-merging nixos/modules/module-list.nix
Auto-merging nixos/doc/manual/release-notes/rl-2111.section.md
Auto-merging nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
Automatic merge failed; fix conflicts and then commit the result.
```
Not sure how to fix this :(
