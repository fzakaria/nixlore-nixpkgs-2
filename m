From: "B1-Rabjerg" <B1-Rabjerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fritzing: added meta.mainProgram
Date: Mon, 15 May 2023 15:31:29 +0000
Message-ID: <232059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232059
X-GitHub-Login: B1-Rabjerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added meta.mainProgram as package name is `fritzing` but binary name is `Fritzing`.

###### Description of changes

Added `meta.mainProgram` as package name is `fritzing` but binary name is `Fritzing` (Capital "F"!).
Otherwise fritzing does not launch with `nix run nixpkgs#fritzing`

Everything else left as-is, as it works.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232059
base-commit: 872c89e5a754a04058b4531e54897db5ca734100
