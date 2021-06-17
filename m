From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox: installing too many fonts crashes the content process
Date: Thu, 17 Jun 2021 14:35:21 +0000
Message-ID: <127224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127224
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**
Steps to reproduce the behavior:
1. install `firefox` and `google-fonts`
2. attempt to load any webpage in firefox
3. observe "tab has crashed" message in the GUI and a lot of "too many file handles for one message" errors in stdout
4. after removing `google-fonts` everything is fine again

**Expected behavior**
webpages load normally

**Notify maintainers**
@edolstra @mweinelt 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.43, NixOS, 21.11.git.c02751f4069M (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre295280.fa0326ce523"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: firefox
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127224
