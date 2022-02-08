From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix evaluation of package sets
Date: Tue, 08 Feb 2022 14:01:53 +0000
Message-ID: <158623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158623
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracted from https://github.com/NixOS/nixpkgs/pull/156870, makes the following command succeed
```
nix-env -f '<nixpkgs>' --arg config 'import <nixpkgs/pkgs/top-level/packages-config.nix>' -qa --drv-path
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158623
base-commit: 6a41e084c312a58e95894d47b703602b78534397
