From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mpvScripts.acompressor: Init at 0.35.1
Date: Fri, 03 Mar 2023 12:32:34 +0000
Message-ID: <219348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219348
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Add nicoo to `lib.maintainers`
- `mpvScripts.acompressor`: Init at 0.35.1

`acompressor` is a script that is part of `mpv`, but providing a separate
derivation makes it easier for users to enable that script in their
configuration (systemwide, through home-manager, or however else)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219348
base-commit: afaf76c45c117805b1fc9d39c6e35550e1116166
