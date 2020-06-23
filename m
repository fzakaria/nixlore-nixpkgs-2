From: "cfsmp3" <cfsmp3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libpromhttp: init at 0.1.1
Date: Tue, 23 Jun 2020 01:00:23 +0000
Message-ID: <91323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91323
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Build the HTTP endpoint for prometheus C library. It's needed to expose the metrics.

###### Things done

Simple derivation that is based on its sister "libprom", pretty much identical to it except for the dependency to libprom itself.

It's an addition, not a change, so it does not break anything. 

- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [X] other Linux distributions

- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91323
base-commit: fd1c513acaecb97e299e331969881e59706709a1
