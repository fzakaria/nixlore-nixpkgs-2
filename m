From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_python311Packages.notebook_6.5.2_=E2=86=92_7.0.?= =?utf-8?q?1?=
Date: Wed, 02 Aug 2023 07:09:48 +0000
Message-ID: <246725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246725
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: `python311Packages.notebook`
- Latest released version: 7.0.1

- Current version on the unstable channel: 6.5.2
- Current version on the stable/release channel: 6.5.2

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@FRidh

-----

Note for maintainers:
1. Please tag this issue in your PR.
2. **They have switched the build backend from jupyter_packaging to hatch**. Therefore build inputs should contain `hatchling` and `hatch-jupyter-builder`.
3. During the build `jlpm` is required. I can only find this package in `jupyterlab`, therefore I have to add it into `nativeBuildInputs` to make it build.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246725
