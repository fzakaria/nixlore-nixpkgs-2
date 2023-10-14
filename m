From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at v1.0.1
Date: Sat, 14 Oct 2023 13:32:03 +0000
Message-ID: <256516.r1678104446@nixpkgs.nixlore.dev>
In-Reply-To: <256516@nixpkgs.nixlore.dev>
References: <256516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256516#pullrequestreview-1678104446
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you please not use poetry2nix in nixpkgs?
Please use buildPythonApplication instead.

> Packages inside nixpkgs must use the [buildPythonPackage](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-function) or [buildPythonApplication](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function) function directly, because we can only provide security support for non-vendored dependencies.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#how-to-contribute-a-python-package-to-nixpkgs-tools
