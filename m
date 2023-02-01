From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jackett 0.20.2264 fails to build on nixos-22.11
Date: Wed, 01 Feb 2023 13:24:43 +0000
Message-ID: <213971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213971
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

```
nixpkgs @ nixos-22.11 $ nix-build -A jackett
```

### Build log
```
Test Run Failed.
Total tests: 125
     Passed: 123
     Failed: 2
 Total time: 2.7680 Seconds
```

### Notify maintainers

@edwtjo @nyanloutre @purcell 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.20230115.2f9fd35`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/store/d6vlzbp9x6ixk1d1gr7if0f2ji6s8q4v-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213971
