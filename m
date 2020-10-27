From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/searx: declarative configuration
Date: Tue, 27 Oct 2020 13:03:22 +0000
Message-ID: <101849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101849
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The pain of having to manually diff the settings.yml on every update,
like if NixOS were some kind of Arch Linux.

###### Things done

- [x] Tested environment substitution
- [x] Tested configuration merging
- [x] Tested service runs
- [x] Remove searx uid,gids
- [x] Document changes in the release notes
- [x] Run more tests for uWSGI
- [x] Figure out why immediate-uid is necessary
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101849
base-commit: 8addce8b60e351669c7e0303a51a370037ce9c3d
