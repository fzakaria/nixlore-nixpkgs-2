From: "jezcope" <jezcope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_codebraid_0.5.0-unstable-2020-08-14_=E2=86=92_0?= =?utf-8?q?.10.3?=
Date: Wed, 27 Sep 2023 16:21:22 +0000
Message-ID: <257670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257670
X-GitHub-Login: jezcope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: codebraid
- Latest released version: [0.10.3](https://pypi.org/project/codebraid/0.10.3/)

- Current version on the unstable channel: 0.5.0-unstable-2020-08-14
- Current version on the stable/release channel: 0.5.0-unstable-2020-08-14

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

@Synthetica9

The currently packaged version of codebraid does not work with the currently packaged version of pandoc as it's too new. The (mathematically weird) error message is `RuntimeError: Pandoc at "pandoc" is version 3.0.1.0, but >= 2.4 is required`... 😆  If I get time before someone else does I'll make a PR, but flagging it up anyway.

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257670
