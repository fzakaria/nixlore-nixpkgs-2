From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_liquidsoap_2.1.4_=E2=86=92_2.2.0?=
Date: Sun, 20 Aug 2023 12:45:29 +0000
Message-ID: <250342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250342
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: liquidsoap
- Latest released version: 2.2.0

- Current version on the unstable channel: 2.1.4
- Current version on the stable/release channel: 2.1.4

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@dandellion @ehmry

-----

Note for maintainers: Please tag this issue in your PR.

-----

Additional context: I have attempted to make this upgrade myself, however this has required more changes than just basic source update – version of liquidsoap now has dependencies on camomile >= 2.0.0 (not packaged yet), `ocaml-metadata` and even after I added packages for those, the build still failed in a way that I wasn’t able to figure out.

It is important that we keep this package up-to date as I have found couple instances already where the documentation was no longer applicable to the version available in nixpkgs, leading me to get stuck.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250342
