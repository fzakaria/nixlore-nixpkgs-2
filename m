From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam browser protocol always opens a new copy of steam
Date: Sat, 13 Mar 2021 01:30:37 +0000
Message-ID: <116125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116125
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. install `steam`
2. open an instance of `steam`
3. run `steam steam://rungameid/1055540` (or substitute the game id for any game id you have installed, you can find the app id for any game [here](https://steamdb.info/apps/)) - note how a **new** instance of `steam` is launched to run the game

**Expected behavior**
A clear and concise description of what you expected to happen.

I used to run `steam steam://rungameid/1055540` and the already open instance of `steam` would launch a game, but now when I run this command a new instance of `steam` is launched and the game runs.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

I'm not sure when this problem started... it used to work fine, but I haven't checked in a while :man_shrugging:

https://developer.valvesoftware.com/wiki/Steam_browser_protocol

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.97, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2642.88f00e7e12d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: steam
# a list of nixos modules affected by the problem
module:
```
random ping of people who I think use `steam` on NixOS: @danieldk @jonringer @bbigras @danieldk @nyanloutre @ashkitten

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116125
