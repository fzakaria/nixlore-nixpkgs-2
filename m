From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rspamd for aarch64 is broken on latest unstable
Date: Wed, 04 Nov 2020 10:57:01 +0000
Message-ID: <102751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102751
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
rspamd for aarch64 can't find luajit and fails to build.

**To Reproduce**
`nix build github:NixOS/nixpkgs#legacyPackages.aarch64-linux.rspamd`

At the moment of writing, the latest unstable seems to be `34ad166a830d3ac1541dcce571c52231f2f0865a`.

**Expected behavior**
Build succeeds

**Screenshots**
n/a

**Additional context**
Hydra build log: https://hydra.nixos.org/build/128842971/nixlog/1

**Notify maintainers**
@avnik @fpletz @globin

**Metadata**
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - rspamd
# a list of nixos modules affected by the problem
module:
 - rspamd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102751
