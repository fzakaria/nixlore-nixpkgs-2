From: "cfsmp3" <cfsmp3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libprom: init at 0.1.1
Date: Thu, 18 Jun 2020 03:52:43 +0000
Message-ID: <90706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Build prometheus C library which I need for something that depends on it.

###### Things done

It's simple derivation except that it requires a one character patch. 

It's an addition, not a change, so it does not break anything. 

- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [X] other Linux distributions

- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90706
base-commit: 7aaffa71dcb00406d5501c51bf198b7eb10e1ce1
