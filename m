From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki: UI controls in the "preferences" pages are broken
Date: Thu, 10 Aug 2023 13:48:43 +0000
Message-ID: <248357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248357
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The anki package has some broken UI controls in 'preferences'.
The core functionality works, but not all of the UX toggles do.

### Steps To Reproduce

Go to 'Tools -> Preferences -> Review' and try to click any of the checkboxes.


### Expected behavior

Checkboxes should check.
### Additional context

This occurs on the 2.1.65 package too: https://github.com/NixOS/nixpkgs/pull/229480

I've only tried to reproduce it on X, I'm unsure if it reproduces under wayland.

### Notify maintainers

@euank oh hey that's me

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.7, NixOS, 23.11 (Tapir), 23.11.20230802.66aedfd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`

$ anki --version
Running with temporary Qt5 compatibility shims.
Run with DISABLE_QT5_COMPAT=1 to confirm compatibility with Qt6.
Preparing to run...
Anki 2.1.61
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248357
