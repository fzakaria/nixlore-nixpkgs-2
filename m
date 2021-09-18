From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dhallPackages.dhall-packages fails to build:
Date: Sat, 18 Sep 2021 08:09:10 +0000
Message-ID: <138374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138374
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dhallPackages.dhall-packages` fails to build as: https://hydra.nixos.org/build/153554204

```
dhall: 
Error: Failed to resolve imports. Error list:

 /nix/store/x4llzr6mpaaawbg0g1ggc7gh040wzjlv-Prelude-12.0.0-9f248138f69ee5e22192dc3d0417d5c77b189e04-source/Prelude/JSON/package.dhall
   /nix/store/x4llzr6mpaaawbg0g1ggc7gh040wzjlv-Prelude-12.0.0-9f248138f69ee5e22192dc3d0417d5c77b189e04-source/Prelude/JSON/renderYAML
  sha256:862b535f6b905f1ce4b83207c58dd53ce5af0026da4c0960a3aec90fdbbb3eb0
     /nix/store/x4llzr6mpaaawbg0g1ggc7gh040wzjlv-Prelude-12.0.0-9f248138f69ee5e22192dc3d0417d5c77b189e04-source/Prelude/Optional/map
  sha256:e7f44219250b89b094fbf9996e04b5daafc0902d864113420072ae60706ac73d

Error: Unbound variable: Optional/fold

10         Optional/fold
```

### Notify maintainers

Maybe @Gabriel439 ?  (`dhallPackages.dhall-packages.meta.maintainers` is not present).

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: dhallPackages.dhall-packages
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138374
