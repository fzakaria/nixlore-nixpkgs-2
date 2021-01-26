From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/test/dnscrypt-wrapper: fix test
Date: Tue, 26 Jan 2021 18:22:46 +0000
Message-ID: <110871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110871
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The test was broken by the inclusion of the default dnscrypt-proxy
configuration in e4c49db6.


###### Things done

- [x] Tested via `nixosTests.dnscrypt-wrapper`
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @waynr @Atemu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110871
base-commit: 44b20586717defe6765f258f5acbcea89de7a440
