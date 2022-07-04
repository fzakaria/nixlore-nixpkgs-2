From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.spacy_models: build failure for spacy models
Date: Mon, 04 Jul 2022 18:59:39 +0000
Message-ID: <180155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180155
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *python39Packages.spacy_models.en_core_web_sm*

### Build log
[log gist](https://gist.github.com/MoritzBoehme/f6e0cef748db5d877b4efb8b3eeea7ad)

### Additional context
It seems the models have not been updated for a while, or there is a check in place that is outdated.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.49, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-21.11pre324423.34ad3ffe08a, nixpkgs-21.11pre325327.30f73c6493b"`
 - channels(moritz): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180155
