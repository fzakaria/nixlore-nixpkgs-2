From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam try to update at every start, preventing offline lauch
Date: Sat, 27 Jun 2020 15:48:49 +0000
Message-ID: <91670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91670
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since I first used steam on nixos, it try to update every time I start to lauch it. This include when I am offline, making it refusing to start, as it can't connect to internet to update, and offer no way to not update it.

**To Reproduce**
When online, run `nix-shell -p steam --command steam`, and connect to an account.
close steam
stop the internet connection
run `nix-shell -p steam --command steam`
steam refuse to start, after trying to extract package, saying "Fatal Error: Steam needs to be online to update. Please confirm your network connection and try again".

**Expected behavior**
Steam open a pop-up saying I am offline, but allow me to proceed anyway.

**Additional context**
The game I want to play offline is a proton game, but it have bugs with vanilla wine, and proton refuse to work due to missing steam (I use smartsteamemu for both vanilla wine and proton).


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.4, NixOS, 20.09pre231796.22a81aa5fc1 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre231796.22a81aa5fc1"`
 - channels(marius): `"home-manager, mariusnur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: steam
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91670
