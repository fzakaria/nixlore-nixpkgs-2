From: "yisraeldov" <yisraeldov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LBRY will not start because of permission error
Date: Tue, 20 Apr 2021 09:42:55 +0000
Message-ID: <119933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119933
X-GitHub-Login: yisraeldov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
LBRY will not start because there is a permissions error

**To Reproduce**
Steps to reproduce the behavior:
1. start lbry
2. will not start
3. `chmod a+wrx  /home/yisraeldov/.local/share/lbry/lbryum/lbc_mainnet/headers`
4. Now you can start

**Expected behavior**
LBRY should start without this


**Notify maintainers**
@enderger

**Metadata**
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.24, NixOS, 20.09.3866.9a1672105db (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-20.09.3866.9a1672105db, nixos-unstable-21.05pre283367.0a5f5bab0e0"`
 - channels(yisraeldov): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119933
