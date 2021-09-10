From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: embeddedd browser not working with latest update
Date: Fri, 10 Sep 2021 13:40:18 +0000
Message-ID: <137279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137279
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Steam's in-app web browser no longer works with the latest [Steam update (September 10)](https://steamcommunity.com/games/593110/announcements/detail/2941402621044012222).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable steam using the option `programs.steam.enable = true;`
2. Launch steam

Note: you might have to manually force Steam to check for updates, to get the latest build.

Potentially related issue: https://github.com/ValveSoftware/steam-for-linux/issues/7935

### Expected behavior
To be able to use the in-app web browser.

### Screenshots
https://i.imgur.com/nOXpR21.png

### Notify maintainers
@jagajaga @jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.62, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.11pre308541.6fc5211eddd"`
 - channels(owner): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137279
