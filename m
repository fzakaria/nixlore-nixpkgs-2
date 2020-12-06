From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: journald: log nixos-version in entries
Date: Sun, 06 Dec 2020 17:03:39 +0000
Message-ID: <106081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106081
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It would be useful if `journalctl` would show not just the hostname, but also the `nixos-version`.

**Expected behavior**
Aside from the hostname, `journalctl` would also show the `nixos-version`.

**Additional context**
`journalctl` shows what host a log item belongs to. On NixOS, it would be convenient to also know what revision it belongs to. That makes it easier to track down when an issue started occuring.

I imagine this isn't easily possible without a systemd change. This will take up slightly more storage.

**Notify maintainers**
cc @flokli 

**Metadata**
-

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106081
