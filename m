From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/postfix: fix masterCf type
Date: Thu, 10 Dec 2020 17:52:36 +0000
Message-ID: <106580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106580
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`unix-dgram` was introduced in Postfix 3.4 and is currently not allowed by this module.

###### Things done

- Built on platform(s)
   - [x] NixOS
- [x] Tested via one or more NixOS test(s): `postfix.nix`
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106580
base-commit: 656888e1ec079e98de5dd0e3b28a29d290ea101d
