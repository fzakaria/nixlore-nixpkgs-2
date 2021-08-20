From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cryptsetup cannot be built statically
Date: Fri, 20 Aug 2021 12:22:21 +0000
Message-ID: <134948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134948
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
nix-build -A pkgsStatic.cryptsetup
```

This would be useful for reducing initramfs size.  cryptsetup has a `--enable-static-cryptsetup` configure flag, so it should be possible!

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: cryptsetup
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134948
