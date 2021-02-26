From: "fxkrait" <fxkrait@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postman Interceptor not connecting
Date: Fri, 26 Feb 2021 04:40:52 +0000
Message-ID: <114429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114429
X-GitHub-Login: fxkrait
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Postman Interceptor does not connect between Google Chrome and Postman.

**To Reproduce**
Steps to reproduce the behavior:
1. Install google-chrome
2. Install postman
3. Install Postman Interceptor addon in Chrome (https://chrome.google.com/webstore/detail/postman-interceptor/aicmkgpgakddgnaphhhpliifpcfhicfo)
4. Run google-chrome and postman
5. Install Postman Interceptor Bridge in Postman (click button in Postman UI).
     - (Said button would appear in same region as attached image, but I have already clicked it, so it does not show).
6. Turn Capture cookies on.
7. No connection in Postman

**Expected behavior**
Should connect.

**Screenshots**

![image](https://user-images.githubusercontent.com/7407672/109255020-0a8a9f00-77a8-11eb-9eb0-92dc4a2d722c.png)

**Additional context**
postman 7.36.1
google-chrome 88.0.4324.182

The above reproduction steps work fine on Arch linux.
- On arch linux, with just chromium installed, it complains that chrome isn't installed (inside Postman) and doesn't work. So I believe google-chrome is required for said functionality.

**Notify maintainers**

@xurei @evanjs

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
greghab@nixGreg> nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                                                                           ~
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.17, NixOS, 20.09.3281.06b11191834 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(greghab): `""`
 - channels(root): `"nixos-20.09.3281.06b11191834, nixos-unstable-21.05pre272380.f6b5bfdb470"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114429
