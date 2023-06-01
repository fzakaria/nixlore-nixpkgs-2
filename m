From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nitter: Name or service not known
Date: Thu, 01 Jun 2023 09:40:08 +0000
Message-ID: <235359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235359
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Nitter always displays "Instance has been rate limited." error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.nitter.enable = true;` and rebuild NixOS
2. Nitter won't be able to access user profiles.

### Expected behavior

Be able to access user profile pages.

### Log
```
nitter[70017]: error: OSError, msg: Device or resource busy
nitter[70017]: Additional info: Name or service not known, token: (tok: "<redacted>", init: (seconds: 1685612206, nanosecond: 48071269), lastUse: (seconds: 1685612206, nanosecond: 48071269), pending: 1, apis: (data: @[], counter: 0)), url>
nitter[70017]: error: OSError, msg: Device or resource busy
nitter[70017]: Additional info: Name or service not known, token: (tok: "<redacted>", init: (seconds: 1685612187, nanosecond: 738983943), lastUse: (seconds: 1685612187, nanosecond: 738983943), pending: 1, apis: (data: @[], counter: 0)), u>
[...]
nitter[70017]: error: OSError, msg: Device or resource busy
nitter[70017]: Additional info: Name or service not known, token: (tok: "<redacted>", init: (seconds: 1685612226, nanosecond: 201097110), lastUse: (seconds: 1685612226, nanosecond: 201097110), pending: 1, apis: (data: @[], counter: 0)), u>
nitter[70017]: error: OSError, msg: Device or resource busy
nitter[70017]: Additional info: Name or service not known, token: (tok: "<redacted>", init: (seconds: 1685612206, nanosecond: 43315619), lastUse: (seconds: 1685612206, nanosecond: 43315619), pending: 1, apis: (data: @[], counter: 0)), url>
```
### Notify maintainers

@Infinidoge @ehmry @erdnaxe

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.30, NixOS, 23.05 (Stoat), 23.05.20230528.a7adead`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(erdnaxe): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235359
