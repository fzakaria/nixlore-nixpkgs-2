From: "earldouglas" <earldouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/minidlna: add options for user and group
Date: Sun, 05 Jun 2022 18:15:57 +0000
Message-ID: <176433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176433
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This adds configuration options to specify the user/group to use for
running the MiniDLNA daemon.

The default `minidlna` user/group will not be created when a different
user/group is specified.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- Tested on NixOS (x86_64-linux) via `nixos-rebuild -I path/to/nixpkgs`
    - [x] Using the default `minidlna` user/group
    - [x] Using a custom user/group

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176433
base-commit: e5bd9bd5d8b40c7923d5d785316ef0451127456f
