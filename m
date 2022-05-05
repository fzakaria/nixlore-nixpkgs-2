From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.vulcan-api: 2.0.3 -> 2.1.1
Date: Thu, 05 May 2022 09:45:26 +0000
Message-ID: <171636.c1118365866@nixpkgs.nixlore.dev>
In-Reply-To: <171636@nixpkgs.nixlore.dev>
References: <171636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171636#issuecomment-1118365866
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/69ivwiazrqlkxrpxmgardk7adr5c5ziv-homeassistant-test-vulcan-2022.5.0.drv' failed with exit code 1;
       last 10 log lines:
       > ../../nix/store/kri6b8lxdxpfwzyj6gvalrasrpsgn1as-python3.9-future-0.18.2/lib/python3.9/site-packages/future/standard_library/__init__.py:65
       > ../../nix/store/kri6b8lxdxpfwzyj6gvalrasrpsgn1as-python3.9-future-0.18.2/lib/python3.9/site-packages/future/standard_library/__init__.py:65
       > ../../nix/store/kri6b8lxdxpfwzyj6gvalrasrpsgn1as-python3.9-future-0.18.2/lib/python3.9/site-packages/future/standard_library/__init__.py:65
       >   /nix/store/kri6b8lxdxpfwzyj6gvalrasrpsgn1as-python3.9-future-0.18.2/lib/python3.9/site-packages/future/standard_library/__init__.py:65: DeprecationWarning: the imp module is deprecated in favour of importlib; see the module's documentation for alternative uses
       >     import imp
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR tests/components/vulcan/test_config_flow.py
       > ========================= 4 warnings, 1 error in 3.42s =========================
       For full logs, run 'nix log /nix/store/69ivwiazrqlkxrpxmgardk7adr5c5ziv-homeassistant-test-vulcan-2022.5.0.drv'.
error: 1 dependencies of derivation '/nix/store/7g8cm8sjsg325xizd2sn6m4mrk7mmqzl-review-shell.drv' failed to build
```
