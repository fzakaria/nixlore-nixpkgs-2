From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_python3Packages.bcrypt_4.0.0_=E2=86=92_4.0.1?=
Date: Thu, 16 Mar 2023 13:29:08 +0000
Message-ID: <221492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221492
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is especially important for Home Assistant, which [depends on 4.0.1 exactly](https://github.com/home-assistant/core/pull/86338) and fails to build without it.
```
ERROR: Could not find a version that satisfies the requirement bcrypt==4.0.1 (from homeassistant) (from versions: none)
ERROR: No matching distribution found for bcrypt==4.0.1
```
- Package name: `python3Packages.bcrypt`
- Latest released version: `4.0.1`

- Current version on the unstable channel: `4.0.0`
- Current version on the stable/release channel: `4.0.0`

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@domenkozar @mweinelt

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221492
