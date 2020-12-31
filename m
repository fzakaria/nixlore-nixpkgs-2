From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-modules.weasyprint: 50 -> 52
Date: Thu, 31 Dec 2020 08:08:38 +0000
Message-ID: <107976.c752882943@nixpkgs.nixlore.dev>
In-Reply-To: <107976@nixpkgs.nixlore.dev>
References: <107976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107976#issuecomment-752882943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107976` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- python37Packages.weasyprint
- python37Packages.xml2rfc
- python38Packages.weasyprint
- xml2rfc (python38Packages.xml2rfc)
- python39Packages.weasyprint
- python39Packages.xml2rfc
- sourcehut.metasrht

weasyprint:

File "/nix/store/1pmbm2hpjvll1kmaz8c5njkh753sqfkj-python3.7-pytest-6.1.2/bin/.pytest-wrapped", line 9 in <module>
/nix/store/2kq3igrr75pj6nay6phchgn5x1z1f30z-stdenv-darwin/setup: line 1317: 49611 Segmentation fault: 11  pytest -k 'not test_font_stretch'

python3.8-pgpy:
tests fail on sandbox due to network access

python-3.8-cfn-lint:
FAILED test/integration/test_quickstart_templates.py::TestQuickStartTemplates::test_templates
FAILED test/integration/test_quickstart_templates_non_strict.py::TestQuickStartTemplates::test_module_integration
FAILED test/integration/test_quickstart_templates_non_strict.py::TestQuickStartTemplates::test_templates
================== 3 failed, 497 passed, 1 warning in 59.83s ===================
