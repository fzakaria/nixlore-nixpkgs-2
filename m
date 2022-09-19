From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librewolf is outdated on Nixos 22.05 and maybe on unstable as well
Date: Mon, 19 Sep 2022 16:41:41 +0000
Message-ID: <191944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191944
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm new to Nixos but it is my understanding that the librewolf package in 22.05 is outdated (103.0-3), as Firefox 104 brought numerous [security fixes](https://www.mozilla.org/security/advisories/mfsa2022-33/). The unstable channel has got librewolf 104.0-1, which also doesn't correspond to the current version of firefox (104.0.2).

Also, why doesn't the librewolf package follow the version number of firefox (104.0.2) but is missing the last digit? Can i rely on librewolf being up-to-date? 

I tried to send an email to the listed package maintainer @squalus but the email was returned as undeliverable.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191944
