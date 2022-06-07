From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jupyter qtconsole no longer starts
Date: Tue, 07 Jun 2022 15:16:54 +0000
Message-ID: <176726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176726
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
jupyter qtconsole no longer starts

```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

fish: Job 1, 'jupyter-qtconsole' terminated by signal SIGABRT (Abort)
```

### Steps To Reproduce
> nix-shell -p python3Packages.qtconsole                               
> jupyter-qtconsole 

### Expected behavior
Jupyter qtconsole starts.

### Additional context
NixOS 22.05.538.d9794b04bff

Probably a missing ``wrapQtApp``.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176726
