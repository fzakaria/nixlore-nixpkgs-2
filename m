From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teleport: missing xdg-open
Date: Thu, 08 Apr 2021 10:14:44 +0000
Message-ID: <118799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118799
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Browser page fails to open if no `xdg-utils` installed on the system. [Source](https://github.com/gravitational/teleport/blob/3f9f33408dd2527cf5abce2366ece047a6a59a5a/constants.go#L666)

**To Reproduce**
Steps to reproduce the behavior:
1. Setup teleport using SAML (might need enterprise license)
2. Login using tsh + SAML
3. No errors thrown, but the browser page doesn't open

**Expected behavior**
Browser page should open and ask for credentials.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 21.05pre281004.3d1a7716d7f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(ymatsiuk): `""`
 - channels(root): `"nixos-21.05pre281004.3d1a7716d7f, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: teleport
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118799
