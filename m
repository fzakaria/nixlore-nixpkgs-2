From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?ocamlPackages.camomile:_1.0.2_=E2=86=92_2.0.0?=
Date: Sun, 02 Apr 2023 04:32:24 +0000
Message-ID: <224318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224318
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: ocamlPackages.camomile
- Latest released version: 2.0.0

- Current version on the unstable channel: 1.0.2
- Current version on the stable/release channel: 1.0.2

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@vbgl

-----

Note for maintainers:

I was looking to do the 4.5.0 Soupault upgrade, but I ran into Camomile 2.x dependency issue.

It looks like Camomile switched maintainers: https://github.com/savonet/Camomile
And the upgrade had some notable breaking changes: https://discuss.ocaml.org/t/ann-camomile-2-0-0-is-out/11751/

My experience in this ecosystem is too low to know what needs to be done. Does it need a `2_0_0.nix` file while the dust settles on other project upgrading? Are the `configurePhase` and `postInstall` hooks still relevant? Is `cppo` needed? Does it get moved to a more modern (e.g. 5.x) version of the packages?

Please feel free to tag me to review and test build it if @vbgl could use the extra eyes and/or testing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224318
