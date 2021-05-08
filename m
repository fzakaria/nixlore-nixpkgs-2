From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.systemd-networkd evaluation failure
Date: Sat, 08 May 2021 22:34:09 +0000
Message-ID: <122258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122258
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

While evaluating `nixosTests.systemd*`:
```
A definition for option `boot.extraModulePackages.[definition 1-entry 1]' is not of type `package'. Definition values:
- In `<unknown-file>': null
```
**To Reproduce**
Steps to reproduce the behavior:
```
nix-build -A nixosTests.systemd-networkd-dhcpserver
```
Found in #122201. I haven't narrowed down exactly which attribute it is yet.

Refs #122042

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@NixOS/systemd

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: systemd
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122258
