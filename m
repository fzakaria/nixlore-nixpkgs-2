From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pidgin doesn't connect to jabber servers with letsencrypt certificates
Date: Wed, 13 Oct 2021 16:28:18 +0000
Message-ID: <141537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141537
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Looks like after expiration of root certificate used by letsencrypt pidgin can't connect to jabbers servers that use letsencrypt. At least I can't connect to `jabber.ru` with the following error:
```
Unable to validate certificate
The certificate for jabber.ru could not be validated. The certificate chain presented is invalid.
```
At the same time it works fine under Arch Linux.

### Steps To Reproduce
Try to connect to jabbar.ru account.

### Expected behavior
It should connect.

### Notify maintainers
@vcunat 

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.10, NixOS, 21.05.20211010.93ca5ab (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(root): `"nixos-21.05.3761.93ca5ab64f7"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/141537
