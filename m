From: "axeltlarsson" <axeltlarsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.spacy won't build on Darwin x86
Date: Sat, 30 Apr 2022 19:19:16 +0000
Message-ID: <171055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171055
X-GitHub-Login: axeltlarsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

python3Packages.spacy won't build on my macOS x86 machine apparently due to ‘python3.9-parameterizedtestcase-0.1.0’ being marked as broken.

    error: Package ‘python3.9-parameterizedtestcase-0.1.0’ in /nix/store/m0sa64bwv0iaa1b4d5wmznmm83k5qbq1-nixpkgs/nixpkgs/pkgs/development/python-modules/parameterizedtestcase/default.nix:26 is marked as broken, refusing to evaluate.

### Steps To Reproduce

1. `nix-shell -p "python3Packages.spacy"`

### Expected behavior

The spacy module is made available for use in my Python environment.

### Notify maintainers

@mweinelt

### Metadata
```console
❯  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.4.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(axel): `"home-manager, nixpkgs"`
 - nixpkgs: `/Users/axel/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171055
