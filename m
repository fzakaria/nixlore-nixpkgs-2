From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] firefox: 86.0.1 -> 87.0; firefox-esr: 78.8.0esr -> 78.9.0esr
Date: Mon, 22 Mar 2021 14:11:01 +0000
Message-ID: <117233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117233
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://www.mozilla.org/en-US/firefox/78.9.0/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2021-11/

https://www.mozilla.org/en-US/firefox/87.0/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2021-10/



###### Things done

- [x] Completed `nixos/tests/firefox.nix`
- Tested on
  - [x] x86_64 Linux X11
  - [x] x86_64 Linux Wayland & Pipewire
  - [ ] aarch64 Linux X11
  - [ ] aarch64 Linux Wayland & Pipewire

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117233
base-commit: 04a37553f2fcd6f2f513b8e81b7e8e20ebf62d2b
