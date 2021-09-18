From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libinput configuration not respected
Date: Sat, 18 Sep 2021 15:40:29 +0000
Message-ID: <138437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138437
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Tap-to-click becomes more like tap-and-drag.

### Steps To Reproduce
Enable tap-to-click on libinput and witness tap-and-drag like behavior without enabling it. Tap-and-drag no longer works for highlighting.

### Expected behavior
Tap-to-click is tap-to-click, not tap-and-drag.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Same as https://github.com/NixOS/nixpkgs/issues/138435, appeared at the same time.

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/138437
