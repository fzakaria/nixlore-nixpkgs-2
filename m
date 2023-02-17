From: "bfcns" <bfcns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.loader.timeout = null setting is not indefinite.
Date: Fri, 17 Feb 2023 22:50:29 +0000
Message-ID: <216877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216877
X-GitHub-Login: bfcns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Does not show boot menu indefinitely, it does not show boot menu at all.

### Steps To Reproduce
Steps to reproduce the behavior:
 set 
boot.loader.timeout = null;

### Expected behavior
Should show the boot menu indefinitely, tested on systemd-boot

### Notify maintainers
@volth @pennae @infinisil @bobvanderlinden 

### Metadata
```console
- system: `"x86_64-linux"`
- host os: `Linux 5.15.94, NixOS, 22.11 (Racoon), 22.11.20230216.2fb7d74`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix 2.11.1)`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216877
