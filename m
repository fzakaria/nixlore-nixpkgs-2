From: "Keij0" <Keij0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [21.05] tdesktop: 2.7.4 -> 2.7.6 required to remove a segfault on voice message recording
Date: Thu, 03 Jun 2021 16:59:04 +0000
Message-ID: <125533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125533
X-GitHub-Login: Keij0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After updating from 20.09 to 21.05, tdesktop got bumped from 2.4.4 to 2.7.4, which segfaults while trying to record voice messages, currently unstable only has 2.7.4 as well, I guess a bump to 2.7.6 is required to fix the issue as per [https://github.com/telegramdesktop/tdesktop/issues/16365](https://github.com/telegramdesktop/tdesktop/issues/16365)

**To Reproduce**
Steps to reproduce the behavior:
1. Try to record a voice message
2. the application will hang
3. and segfault afterwards, generating a coredump visible from coredumpctl

**Expected behavior**
A voice message should start recording

**Screenshots**
![photo_2021-06-03_18-49-46](https://user-images.githubusercontent.com/20029608/120682283-93e2f900-c49c-11eb-87da-b87865ced0f4.jpg)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@udf 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05.641.5237039cc1e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.05.641.5237039cc1e"`
 - channels(patjaw): `"nixos-unstable-21.05pre288911.65d6153aec8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: tdesktop
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125533
