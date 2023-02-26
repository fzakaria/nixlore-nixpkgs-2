From: "deemp" <deemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix shell` doesn't provide completions
Date: Sun, 26 Feb 2023 19:12:36 +0000
Message-ID: <218489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218489
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Completions don't work when in a `nix shell`.

For example, `nix shell nixpkgs#cabal-install` doesn't provide completions for `cabal`.

### Steps To Reproduce
```
nix shell nixpkgs#cabal-install
cabal in<TAB>
cabal index.html
```
where `index.html` is a random file whose name prefix matches the prefix of a `cabal` command.

### Expected behavior
```
cabal in<TAB>
info     init     install
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218489
