From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Sat, 08 May 2021 22:21:07 +0000
Message-ID: <121648.c835544537@nixpkgs.nixlore.dev>
In-Reply-To: <121648@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#issuecomment-835544537
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121648` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.jupytext
- python39Packages.jupytext

  10 packages built:

- python38Packages.linkify-it-py
- python38Packages.markdown-it-py
- python38Packages.mdit-py-plugins
- python38Packages.pytest-regressions
- python38Packages.uc-micro-py
- python39Packages.linkify-it-py
- python39Packages.markdown-it-py
- python39Packages.mdit-py-plugins
- python39Packages.pytest-regressions
- python39Packages.uc-micro-py

Here's what I got on darwin. The errors look something like this
```
       > = 514 failed, 1930 passed, 97 skipped, 1 xfailed, 40 warnings in 494.94s (0:08:14) =
       For full logs, run 'nix log /nix/store/rhnd70ifznjx1c1fd73sijwiv7z0vwr5-python3.8-jupytext-1.11.2.drv'.
error: builder for '/nix/store/j1d4ayn6a3pmrd8kn3k2kp9sb4l4f9h9-python3.9-jupytext-1.11.2.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED tests/test_trust_notebook.py::test_ipynb_notebooks_can_be_trusted_even_with_metadata_filter[/private/tmp/nix-build-python3.9-jupytext-1.11.2.drv-0/source/tests/notebooks/ipynb_py/cat_variable.ipynb]
       > FAILED tests/test_trust_notebook.py::test_ipynb_notebooks_can_be_trusted_even_with_metadata_filter[/private/tmp/nix-build-python3.9-jupytext-1.11.2.drv-0/source/tests/notebooks/ipynb_py/Notebook_with_more_R_magic_111.ipynb]
       > FAILED tests/test_trust_notebook.py::test_ipynb_notebooks_can_be_trusted_even_with_metadata_filter[/private/tmp/nix-build-python3.9-jupytext-1.11.2.drv-0/source/tests/notebooks/ipynb_py/frozen_cell.ipynb]
       > FAILED tests/test_trust_notebook.py::test_ipynb_notebooks_can_be_trusted_even_with_metadata_filter[/private/tmp/nix-build-python3.9-jupytext-1.11.2.drv-0/source/tests/notebooks/ipynb_py/Notebook with function and cell metadata 164.ipynb]
       > FAILED tests/test_trust_notebook.py::test_ipynb_notebooks_can_be_trusted_even_with_metadata_filter[/private/tmp/nix-build-python3.9-jupytext-1.11.2.drv-0/source/tests/notebooks/ipynb_py/Notebook_with_R_magic.ipynb]
       > FAILED tests/test_trust_notebook.py::test_ipynb_notebooks_can_be_trusted_even_with_metadata_filter[/private/tmp/nix-build-python3.9-jupytext-1.11.2.drv-0/source/tests/notebooks/ipynb_py/nteract_with_parameter.ipynb]
       > FAILED tests/test_trust_notebook.py::test_ipynb_notebooks_can_be_trusted_even_with_metadata_filter[/private/tmp/nix-build-python3.9-jupytext-1.11.2.drv-0/source/tests/notebooks/ipynb_py/World population.ipynb]
       > FAILED tests/test_trust_notebook.py::test_ipynb_notebooks_can_be_trusted_even_with_metadata_filter[/private/tmp/nix-build-python3.9-jupytext-1.11.2.drv-0/source/tests/notebooks/ipynb_py/Notebook with metadata and long cells.ipynb]
       > FAILED tests/test_trust_notebook.py::test_text_notebooks_can_be_trusted[/private/tmp/nix-build-python3.9-jupytext-1.11.2.drv-0/source/tests/notebooks/percent/hydrogen.py]
       > = 514 failed, 1930 passed, 97 skipped, 1 xfailed, 56 warnings in 482.50s (0:08:02) =
       For full logs, run 'nix log /nix/store/j1d4ayn6a3pmrd8kn3k2kp9sb4l4f9h9-python3.9-jupytext-1.11.2.drv'.
```
