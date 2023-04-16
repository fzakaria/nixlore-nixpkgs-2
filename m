From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox 112.0+ crashes on Wayland with scaling
Date: Sun, 16 Apr 2023 22:49:51 +0000
Message-ID: <226539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226539
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Recurring but sudden crashes.

### Steps To Reproduce
Using it over multiple hours / days (without reboot) on unstable

### Expected behavior
No crashes or within reproducible actions 

### Screenshots
---

### Additional context
https://crash-stats.mozilla.org/report/index/d38cdbf0-bd3a-450f-9840-522800230416
https://crash-stats.mozilla.org/report/index/404af7aa-94ac-449d-8ec8-adff10230416
https://crash-stats.mozilla.org/report/index/be5b9392-9784-425f-886e-b8c730230414
https://crash-stats.mozilla.org/report/index/817396ba-c909-4873-b746-632d30230414

(four examples in the past three days)

### Notify maintainers

@lovesegfault
@hexa

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.11, NixOS, 23.05 (Stoat), 23.05.20230416.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/gs6fkh869l6nj9dws2dd8w217iq60337-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226539
