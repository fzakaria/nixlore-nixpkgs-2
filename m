From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Poetry source link on https://search.nixos.org is pointing to poetry2nix
Date: Wed, 29 Sep 2021 18:34:32 +0000
Message-ID: <139951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139951
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
"Source" link in search result on https://search.nixos.org for Poetry package is pointing to poetry2nix source code instead of poetry.

### Steps To Reproduce
Steps to reproduce the behavior:
1. [Search for poetry](https://search.nixos.org/packages?channel=21.05&from=0&size=50&sort=relevance&type=packages&query=poetry)
2. Click on "Source" link in "poetry" package. This will point you to [poetry2nix](https://github.com/NixOS/nixpkgs/blob/nixos-21.05/pkgs/development/tools/poetry2nix/poetry2nix/default.nix#L344) instead of [poetry](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/poetry/default.nix)

### Expected behavior
When clicking on "Source" link in "poetry" package search results I want to get to "poetry" source code

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@adisbladis

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139951
