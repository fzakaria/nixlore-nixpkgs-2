From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Is nix.gc.dates still in use or nixos-only?
Date: Wed, 10 Mar 2021 06:05:40 +0000
Message-ID: <115699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115699
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On this wiki page:
https://nixos.wiki/wiki/Storage_optimization

This example is given:

```
nix.gc = {
  automatic = true;
  dates = "weekly";
  options = "--delete-older-than 30d";
};
```

However when attempting to use it with nix-darwin, I get this:

```
building the system configuration...
error: while evaluating 'evalModules' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:62:17, called from /nix/store/mvaxd88862wfnlgzqj7qsck0cgikkrxk-darwin
/darwin/eval-config.nix:25:10:
The option `nix.gc.dates' does not exist. Definition values:
- In `/Users/spease/.nixpkgs/darwin-configuration.nix': "weekly"
```

Is this option nixos-only?

Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115699
