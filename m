From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AQBanking cannot connect to OFX providers in 6.0.2
Date: Tue, 17 Nov 2020 21:18:48 +0000
Message-ID: <104095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104095
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

With aqbanking 5.7.8, I can e.g. request the balance for an existing account, with aqbanking 6.0.2 it fails

**To Reproduce**
Steps to reproduce the behavior:
1. Setup aqbanking
2. /nix/store/zg04zl84pp3r75qzc3ynar104i1kw0iy-aqbanking-5.7.8/bin/aqbanking-cli request --balance --account=XXXXXXXXXX
3. /nix/store/15wi0fgjphvxiqhans7m1rhdy59zfld8-aqbanking-6.0.2/bin/aqbanking-cli request --balance --account=XXXXXXXXXX

**Expected behavior**
Both versions should return balance information.

**Output**
aqbanking-6.0.2 prints the following:
```
Error Sending commands to provider "aqofxconnect":-104
accountInfoList {
} #accountInfoList

securityList {
} #securityList

messageList {
} #messageList
```
**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09.1758.3090c650411 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(aidenn): `""`
 - channels(root): `"nixos-20.09.1758.3090c650411"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104095
