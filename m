From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape fails to run from `nix shell`
Date: Fri, 23 Oct 2020 13:48:47 +0000
Message-ID: <101466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101466
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
$ nix shell nixpkgs#inkscape

$ inkscape
No protocol specified
ConcreteInkscapeApplication<T>::create_window: Should not be called!
```
```
$ which inkscape
/nix/store/r770brq0w2l6xj7wcpvb92j26mixk026-inkscape-1.0.1/bin/inkscape
```
**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

nixpkgs is probably cfed29bfcb28259376713005d176a6f82951014a

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101466
