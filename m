From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yuzu-mainline doesn't build on 21.05
Date: Sat, 26 Jun 2021 18:08:39 +0000
Message-ID: <128239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128239
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

`yuzu-mainline` fails to build.

**To Reproduce**
Steps to reproduce the behavior:
1. add `yuzu-mainline` to `environment.systemPackages`.
2. `nixos-rebuild switch`
3. observe failure

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

most relevant part of build log:
```
[ERROR] fatal: git cat-file: could not get object info
[ERROR] Unrecognized git object type:
[ERROR] Unable to checkout eac2416b8fdb2cb9c867a538100bf95326bad75b from https://github.com/yuzu-emu/mbedtls.
[ERROR] builder for '/nix/store/dqa14b10hb9w2s4758v6zqhr9wyn9m5g-source.drv' failed with exit code 1
```
**Notify maintainers**

@IvarWithoutBones

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
builtins.fetchTarball {
  name = "nixos-stable-2021-06-25";
  url = "https://github.com/nixos/nixpkgs/archive/b72bde7c4a1f9c9bf1a161f0c267186ce3c6483c.tar.gz";
  sha256 = "1cihs542msfldcawcsk6s2bs8bpz82ldy6axsrax8ngw2gllqrcd";
}
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: yuzu-mainline
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128239
