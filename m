From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs lsp-mode broken on nixos-unstable
Date: Sun, 14 Mar 2021 22:04:10 +0000
Message-ID: <116354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116354
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Installing and using `lsp-mode` has been broken for a few days now.

**To Reproduce**
Steps to reproduce the behavior:
1. Install `emacs`
2. Install `lsp-mode`
3. Start emacs and try to start `lsp`

Log messages:

```
Unable to activate package ‘lsp-mode’.
Required package ‘f-0.20.0’ is unavailable
Unable to activate package ‘lsp-ui’.
Required package ‘lsp-mode-6.0’ is unavailable
Unable to activate package ‘lsp-mode’.
Required package ‘f-0.20.0’ is unavailable
```

**Expected behavior**

`lsp-mode` is started.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116354
