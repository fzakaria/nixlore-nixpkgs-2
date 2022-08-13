From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.traits: 6.3.2 -> 6.4.1
Date: Sat, 13 Aug 2022 16:25:35 +0000
Message-ID: <186380.c1214185134@nixpkgs.nixlore.dev>
In-Reply-To: <186380@nixpkgs.nixlore.dev>
References: <186380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186380#issuecomment-1214185134
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/kkb3f0yzahmfd1qzv35j85s98mlsyv9f-python3.9-envisage-6.0.1.drv' failed with exit code 1; last 10 log lines:
  envisage/tests/test_service.py:20
    /private/tmp/nix-build-python3.9-envisage-6.0.1.drv-0/envisage-6.0.1/envisage/tests/test_service.py:20: PytestCollectionWarning: cannot collect test class 'TestApplication' because it has a __init__ constructor (from: envisage/tests/test_service.py)
      class TestApplication(Application):
  
  -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
  =========================== short test summary info ============================
  FAILED envisage/ui/action/tests/test_action_manager_builder.py::ActionManagerBuilderTestCase::test_actions_and_menus_in_groups
  FAILED envisage/ui/action/tests/test_action_manager_builder.py::ActionManagerBuilderTestCase::test_duplicate_group
  FAILED envisage/ui/action/tests/test_action_manager_builder.py::ActionManagerBuilderTestCase::test_duplicate_menu
  ============ 3 failed, 198 passed, 28 skipped, 6 warnings in 3.49s =============
```
