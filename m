From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-modules.weasyprint: 50 -> 52
Date: Thu, 31 Dec 2020 08:13:27 +0000
Message-ID: <107976.c752884019@nixpkgs.nixlore.dev>
In-Reply-To: <107976@nixpkgs.nixlore.dev>
References: <107976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107976#issuecomment-752884019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 107976` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 packages failed to build and are new build failures:

- python37Packages.xml2rfc
- xml2rfc
- (python38Packages.xml2rfc)
- python39Packages.weasyprint
- python39Packages.xml2rfc
- sourcehut.metasrht

2 packages built:

- python37Packages.weasyprint
- python38Packages.weasyprint

ERROR: Could not find a version that satisfies the requirement configargparse>=1.2.3 (from xml2rfc)
ERROR: No matching distribution found for configargparse>=1.2.3

ERROR: Could not find a version that satisfies the requirement appdirs>=1.4.4 (from xml2rfc)
ERROR: No matching distribution found for appdirs>=1.4.4

builder for '/nix/store/kmal5zpm1217y34316g3gcq8c2w3avs1-python3.8-cfn-lint-0.35.1.drv' failed with exit code 1; last 10 log lines:
  test/unit/rules/functions/test_sub_needed.py:30
      /build/source/test/unit/rules/functions/test_sub_needed.py:30: DeprecationWarning: invalid escape sequence \$
	        {'custom_excludes': '^\${self.+}$'}, 0

			  -- Docs: https://docs.pytest.org/en/stable/warnings.html
			    =========================== short test summary info ============================
				  FAILED test/integration/test_quickstart_templates.py::TestQuickStartTemplates::test_templates
				    FAILED test/integration/test_quickstart_templates_non_strict.py::TestQuickStartTemplates::test_module_integration
					  FAILED test/integration/test_quickstart_templates_non_strict.py::TestQuickStartTemplates::test_templates
					    ================== 3 failed, 497 passed, 1 warning in 48.01s ===================
						cannot build derivation '/nix/store/65crvik6h3fh53fdi79p87xvwpcqmvm8-python3.8-moto-1.3.14.drv': 1 dependencies couldn't be buil
