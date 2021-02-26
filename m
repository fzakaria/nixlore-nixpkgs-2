From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/ksm: rewrite using systemd-tmpfiles
Date: Fri, 26 Feb 2021 12:42:47 +0000
Message-ID: <114464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114464
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is to get rid of the ugly systemd-udev-settle dependency.
See #73095 for more information.

###### Things done

- [x] Tested via one or more NixOS test (nixosTests.ksm)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114464
base-commit: d47ee0e7781d9c52864a5772b108bd3392419a3d
