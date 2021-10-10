From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xscreensaver-text command missing
Date: Sun, 10 Oct 2021 14:22:44 +0000
Message-ID: <141183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141183
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since commit 56490749add178fbcdb319eeb1081af761430f2e the command `xscreensaver-text` is missing. It is used by xscreensaver to display text inside the screensavers like system information and kernel versions.

It used to be in the  package, as can be seen from this diff:
https://github.com/NixOS/nixpkgs/commit/56490749add178fbcdb319eeb1081af761430f2e#diff-dd9b750c2171ced1431e1ce5a45cefff0e1f80ffc1edf07c7521e1938c92a561L39-L41
 The same applies to  `xscreensaver-getimage-file` which was also removed by that commit

### Steps To Reproduce
Steps to reproduce the behavior:
1. ` nix-shell -p xscreensaver --run 'xscreensaver-text'`



### Expected behavior
Text is printed when running `xscreensaver-text` instead of
```
  nix-shell -p xscreensaver --run 'xscreensaver-text'
/tmp/nix-shell-23254-0/rc: line 3: xscreensaver-text:
 command not found

```

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@raskin @7c6f434c @Stunkymonkey @rnhmjoj 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.70, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
 - channels(root): `""`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/z7qikyiq6zfhxc7k7721z3zcrlpxy9s6-source`


Maintainer information:
```yaml
-xscreensaver
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141183
