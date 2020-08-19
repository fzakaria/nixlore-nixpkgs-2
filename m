From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firewall blocks ICMP requests by default
Date: Wed, 19 Aug 2020 10:02:25 +0000
Message-ID: <95795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95795
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Firewall blocks ICMP requests (other than ping) by default. This breaks Path MTU Discovery causing tricky to debug network issues (especially when using VPNs). Either way, the way firewall is configured it blocks ICMP requests other than ping. See http://shouldiblockicmp.com/.

**To Reproduce**
Unfortunately, I don't know how to reproduce the issue. Trying to use VPN with a router may cause black holed connection, but it's not guarantee. You may want to modify router MTU settings.

**Expected behavior**
ICMP requests shouldn't be blocked by default.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

I don't know who mantains this module. @edolstra?

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.58, NixOS, 20.03.2819.f0924dbf552 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(xfix): `""`
 - channels(root): `"nixos-20.03.2819.f0924dbf552, home-manager-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95795
