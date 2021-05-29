From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yara: 4.0.5 -> 4.1.1
Date: Sat, 29 May 2021 22:43:49 +0000
Message-ID: <124892.c850909372@nixpkgs.nixlore.dev>
In-Reply-To: <124892@nixpkgs.nixlore.dev>
References: <124892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124892#issuecomment-850909372
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124892` at 5c0ce831 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- apkid
- python38Packages.karton-autoit-ripper
- python38Packages.karton-config-extractor
- python38Packages.karton-yaramatcher
- python38Packages.malduck
- python38Packages.yara-python
- python39Packages.karton-autoit-ripper
- python39Packages.karton-config-extractor
- python39Packages.karton-yaramatcher
- python39Packages.malduck
- python39Packages.yara-python
- yara

--------

Result of `nixpkgs-review pr 124892` at 5c0ce831 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- apkid
- python38Packages.karton-autoit-ripper
- python38Packages.karton-config-extractor
- python38Packages.karton-yaramatcher
- python38Packages.malduck
- python38Packages.yara-python
- python39Packages.karton-autoit-ripper
- python39Packages.karton-config-extractor
- python39Packages.karton-yaramatcher
- python39Packages.malduck
- python39Packages.yara-python
- yara

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/security/yara/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
