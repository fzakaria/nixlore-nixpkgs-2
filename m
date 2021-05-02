From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos rebuild Attribute path missing
Date: Sun, 02 May 2021 14:55:38 +0000
Message-ID: <121520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121520
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running `nixos-rebuild switch` gives back the error

```
error: getting attributes of path '/nix/store/ndngxspqzbq70zz35i3hyjgc51p8ynpg-wayland-protocols-1.20': No such file or directory
```

running `sudo nix-shell -p wayland-protoclols` gives the error

```
build input /nix/store/ndngxspqzbq70zz35i3hyjgc51p8ynpg-wayland-protocols-1.20 does not exist
```


**Expected behavior**
system gets updated succesfully (if wayland isn't in the store it gets downloaded)



**Metadata**
```
> nix-shell -p nix-info --run "nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.105, NixOS, 20.09.3505.12d9950bf47 (Nightingale)`
 ```
(the command doesn't terminate)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121520
