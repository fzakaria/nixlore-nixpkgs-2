From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apptools: 4.5.0 -> 5.1.0
Date: Fri, 26 Mar 2021 18:17:12 +0000
Message-ID: <117696.c808424432@nixpkgs.nixlore.dev>
In-Reply-To: <117696@nixpkgs.nixlore.dev>
References: <117696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117696#issuecomment-808424432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117696` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and already failed to build on hydra master:

- python38Packages.mayavi: log was empty
- python39Packages.apptools: log was empty
- python39Packages.mayavi: log was empty

1 package built:

- python38Packages.apptools

---
```
python3.8-envisage> ======================================================================                                                                                    python3.8-envisage> ERROR: envisage.ui.single_project.tests.test_clean_strings (unittest.loader._FailedTest)                                                                  python3.8-envisage> ----------------------------------------------------------------------                                                                                    python3.8-envisage> ImportError: Failed to import test module: envisage.ui.single_project.tests.test_clean_strings                                                            python3.8-envisage> Traceback (most recent call last):                                                                                                                        python3.8-envisage>   File "/nix/store/5kznrncnp9v828a7i723j72bh9wkbkg7-python3-3.8.8/lib/python3.8/unittest/loader.py", line 436, in _find_test_path                         python3.8-envisage>     module = self._get_module_from_name(name)                                                                                                             python3.8-envisage>   File "/nix/store/5kznrncnp9v828a7i723j72bh9wkbkg7-python3-3.8.8/lib/python3.8/unittest/loader.py", line 377, in _get_module_from_name                   python3.8-envisage>     __import__(name)                                                                                                                                      python3.8-envisage>   File "/build/envisage-4.9.2/envisage/ui/single_project/tests/test_clean_strings.py", line 20, in <module>                                               python3.8-envisage>     from envisage.ui.single_project.project import clean_filename                                                                                         python3.8-envisage>   File "/build/envisage-4.9.2/envisage/ui/single_project/project.py", line 23, in <module>                                                                python3.8-envisage>     import apptools.sweet_pickle                                                                                                                          python3.8-envisage> ModuleNotFoundError: No module named 'apptools.sweet_pickle'                                                                                              python3.8-envisage> ======================================================================                                                                                    python3.8-envisage> ERROR: envisage.ui.single_project.tests.test_project_view (unittest.loader._FailedTest)                                                                   python3.8-envisage> ----------------------------------------------------------------------                                                                                    python3.8-envisage> ImportError: Failed to import test module: envisage.ui.single_project.tests.test_project_view                                                             python3.8-envisage> Traceback (most recent call last):                                                                                                                        python3.8-envisage>   File "/nix/store/5kznrncnp9v828a7i723j72bh9wkbkg7-python3-3.8.8/lib/python3.8/unittest/loader.py", line 436, in _find_test_path                         python3.8-envisage>     module = self._get_module_from_name(name)                                                                                                             python3.8-envisage>   File "/nix/store/5kznrncnp9v828a7i723j72bh9wkbkg7-python3-3.8.8/lib/python3.8/unittest/loader.py", line 377, in _get_module_from_name                   python3.8-envisage>     __import__(name)                                                                                                                                      python3.8-envisage>   File "/build/envisage-4.9.2/envisage/ui/single_project/tests/test_project_view.py", line 16, in <module>                                                python3.8-envisage>     from envisage.ui.single_project.api import Project                                                                                                    python3.8-envisage>   File "/build/envisage-4.9.2/envisage/ui/single_project/api.py", line 15, in <module>                                                                    python3.8-envisage>     from .project import Project
python3.8-envisage>   File "/build/envisage-4.9.2/envisage/ui/single_project/project.py", line 23, in <module>
python3.8-envisage>     import apptools.sweet_pickle
python3.8-envisage> ModuleNotFoundError: No module named 'apptools.sweet_pickle'
python3.8-envisage> ----------------------------------------------------------------------
python3.8-envisage> Ran 224 tests in 2.058s
python3.8-envisage> FAILED (errors=2, skipped=6)
```
