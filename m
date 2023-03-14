From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_request:_rtl88xxau-aircrack_37e27f_=E2=86=92_ee2997?=
Date: Tue, 14 Mar 2023 20:35:26 +0000
Message-ID: <221211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221211
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: rtl88xxau-aircrack
- Latest released version: v5.6.4.2

- Current version on the unstable channel: ee2997
- Current version on the stable/release channel: 37e27f

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

The version in NixOS 22.11 is broken for kernels at least 5.18 https://github.com/NixOS/nixpkgs/commit/3557c0f450dd7cf59ffce62541000fd1e41e18ad
However, it has been fixed in unstable https://github.com/NixOS/nixpkgs/commit/1b659cb5f84581925af74a58f65b781c0570ddc0
Can we please backport to 22.11?

**Notify maintainers**
@alyssais @jethrokuan

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221211
