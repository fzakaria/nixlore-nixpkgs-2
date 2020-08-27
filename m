From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.graphviz: 0.10.1 -> 0.14.1
Date: Thu, 27 Aug 2020 18:51:20 +0000
Message-ID: <96451.r476993037@nixpkgs.nixlore.dev>
In-Reply-To: <96451@nixpkgs.nixlore.dev>
References: <96451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96451#pullrequestreview-476993037
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Few suggested changes while upgrading:
* add ``meta.changelog``
* switch to ``pytestCheckHook`` instead of ``pytest``: https://github.com/NixOS/nixpkgs/blob/6770ab0771703b573a0a1c1f6c238352bebc9c31/doc/languages-frameworks/python.section.md#using-pytestcheckhook
* (Maybe??) remove ``mock`` in favor of ``pytest-mock``, I assume ``pytest-mock`` contains ``mock`` but not sure.

Built the ``pythonPackages.graphviz`` packages with ``nix-review``, not going to build/download all 200+ packages .
