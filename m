From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Slim down iso_gnome output size
Date: Sat, 08 Jan 2022 23:08:14 +0000
Message-ID: <154064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154064
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The iso is now too big for Hydra: https://github.com/NixOS/nixpkgs/issues/141521

```ShellSession
$ nix-build nixos/release.nix -A iso_gnome
[...]
$ du result/
2105304 result/
$ du -h result/
2.1G  result/
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/154064
base-commit: 8aeafc25c9cd9701920599019490d109dd1ea4e9
