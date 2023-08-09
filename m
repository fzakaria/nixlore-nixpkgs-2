From: "gekoke" <gekoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nwg-displays: add optional Hyprland dependencies
Date: Wed, 09 Aug 2023 23:25:00 +0000
Message-ID: <248228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248228
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the dependencies, running `nix run nixpkgs#nwg-displays` results in:
```
Running on Hyprland
wlr-randr package required, but not found, terminating.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248228
base-commit: 23144ffa59a918caa6546005258e57f9e9814a34
