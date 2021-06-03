From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: earthly is missing some compile time flags
Date: Thu, 03 Jun 2021 05:30:34 +0000
Message-ID: <125463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125463
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

1. `earthly --verrsion` prints some information that misses the actual version
2. `earhly +$target` can't do anything as it doesn't know what buildkit image to use

**Expected behavior**

1. The version is properly printed
2. `earthly` knows the default image

**Additional context**

earthly/earthly#1025

**Notify maintainers**

@Mdsp9070
@kalbasit

**Metadata**

```plain
$ nix-shell -p nix-info --run "nix-info -m" -I nixpkgs=channel:nixos-unstable
 - system: `0`
 - host os: `Linux 5.4.119, NixOS, 20.09.20210530.eae0cab (Nightingale)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210531_e8f585b`
 - channels(root): `""`
 - channels(aroemer): `"nixpkgs-20.09.4025.dc326c78a93"`
 - channels(nmelzer): `""`
 - nixpkgs: `0`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- earthly
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125463
