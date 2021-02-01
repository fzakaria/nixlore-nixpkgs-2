From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: use latest jdk
Date: Mon, 01 Feb 2021 14:46:29 +0000
Message-ID: <111537.c770909901@nixpkgs.nixlore.dev>
In-Reply-To: <111537@nixpkgs.nixlore.dev>
References: <111537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111537#issuecomment-770909901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111537` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- python37Packages.skein
- python38Packages.skein
- python39Packages.skein
- sourcetrail
- spark

  3 packages failed to build and are new build failures:

- javaPackages.junit_4_12: log https://termbin.com/31bb <https://termbin.com/31bb>
- javaPackages.mavenHello_1_0: log https://termbin.com/ry1k <https://termbin.com/ry1k>
- javaPackages.mavenHello_1_1: log was empty

5 packages built:

- exhibitor
- global-platform-pro
- maven (maven3)
- plantuml-server
- soapui
