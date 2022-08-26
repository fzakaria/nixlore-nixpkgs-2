From: "cresh" <cresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: msmtpq fails with `can't find the msmtp executable [ msmtp ]`
Date: Fri, 26 Aug 2022 09:29:05 +0000
Message-ID: <188380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188380
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
running `msmtpq` fails with `can't find the msmtp executable [ msmtp ]`

### Steps To Reproduce
Steps to reproduce the behavior:

1. Run `msmtpq --q-mgmt`

The command fails with `can't find the msmtp executable [ msmtp ]`.

(Actually, it fails with an error that is caused by https://github.com/marlam/msmtp-mirror/issues/93, but it boils down to `executable not found`.)

### Expected behavior

The above command should output 

```
  no mail in queue

```

if no mail is in queue.

### Notify maintainers

@peterhoeg 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixpkgs"`
 - channels(crestani): `"nixpkgs"`
 - nixpkgs: `/Users/crestani/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188380
