From: "s9gf4ult" <s9gf4ult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix search disable auto update
Date: Tue, 21 Dec 2021 10:35:17 +0000
Message-ID: <151533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151533
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There is no flag disabling auto updating the packages database. Every time I enter `nix search` it downloads about 26 megs of data. It is not acceptable behavior on a flaky mobile network and/or when internet is not available at all.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix search nixpkgs firefox`

### Expected behavior

Do not download files from then Internet, just use existing database. Or have special flag to force using existing database (with warning or something).

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.84, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151533
