From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clash Verge ships unfree Clash Premium core
Date: Sun, 14 May 2023 03:21:15 +0000
Message-ID: <231778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231778
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Clash Verge itself is licensed under GPLv3, but it ships the proprietary (premium) version of the official clash core.

### Steps To Reproduce
```console
$ nix shell 'nixpkgs#clash-verge' -c clash -v
Clash 2023.03.18 linux amd64 with go1.20.2 Sat Mar 18 12:37:05 UTC 2023
```
### Expected behavior
Clash Verge should not bundle the unfree Clash Premium core.

### Screenshots
![图片](https://github.com/NixOS/nixpkgs/assets/12882091/1363e88f-009e-4c00-abe5-0aab28ee5216)

### Additional context
It is documented how to replace the premium core with the free/opensource one (in Chinese): https://github.com/zzzgydi/clash-verge/wiki/%E4%BD%BF%E7%94%A8%E6%8C%87%E5%8D%97#clash-core%E7%9A%84%E4%BD%BF%E7%94%A8

Maybe we can replace the bundled clash cores with `clash` and `clash-meta` in nixpkgs.

### Notify maintainers
@zendo

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.27, NixOS, 23.05 (Stoat), 23.05.20230506.897876e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231778
