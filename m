From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cinnamon settings gnome-online-accounts is broken
Date: Thu, 18 Nov 2021 17:19:34 +0000
Message-ID: <146507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146507
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Adding an account crashes cinnamon-settings with

```
** (cinnamon-settings.py:34700): ERROR **: 17:57:40.026: GApplication is required for xdg-desktop-portal access in the WebKit sandbox.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. cinnamon-settings online-accounts
2. Click on any account that requires a web sign in (google for ex)
3. crash

### Expected behavior
No crash

### Screenshots

### Additional context

### Notify maintainers
@ myself

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- cinnamon.cinnamon-settings
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146507
