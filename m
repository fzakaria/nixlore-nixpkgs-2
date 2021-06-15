From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update-users-groups.pl malformed JSON string, neither array, object, number, string or atom, at character offset 0
Date: Tue, 15 Jun 2021 16:49:26 +0000
Message-ID: <126971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126971
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

update-users-groups.pl fails with malfomed JSON :-(

nixos-rebuild switch

building Nix...
building the system configuration...
activating the configuration...
malformed JSON string, neither array, object, number, string or atom, at character offset 0 (before "\x{0}\x{0}\x{0}\x{0}...") at /nix/store/iczcvcwxd9pz9agwci6m1f65aywa2jyi-update-users-groups.pl line 294.
Activation script snippet 'users' failed (2)
setting up /etc...
reloading user units for sddm...
reloading user units for user...
setting up tmpfiles
warning: error(s) occurred while switching to the new configuration

**To Reproduce**
Steps to reproduce the behavior:

nixos-rebuild switch

**Expected behavior**

uid and gid tables to be build successfully.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.3.11, channels(root): "nixos-20.09.4321.115dbbe82eb", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
system

# a list of nixos modules affected by the problem
module:
```
system

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126971
