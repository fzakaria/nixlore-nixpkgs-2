From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyqtgraph: use PyQt5 and enable tests
Date: Fri, 30 Oct 2020 02:23:23 +0000
Message-ID: <102100.c719130587@nixpkgs.nixlore.dev>
In-Reply-To: <102100@nixpkgs.nixlore.dev>
References: <102100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102100#issuecomment-719130587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102100` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- cq-editor
- python37Packages.binwalk-full
- python38Packages.binwalk-full

  7 packages failed to build:

- inkcut
- python37Packages.enamlx
- python37Packages.pyqtgraph
- python37Packages.stytra
- python38Packages.enamlx
- python38Packages.pyqtgraph
- python38Packages.stytra
```
File "/nix/store/r7hg8phncbli7v4lygxpsq3qbirjc0b3-python3.7-pytest-5.4.3/lib/python3.7/site-packages/_pytest/main.py", line 240 in pytest_cmdline_main
File "/nix/store/whvjjgdmj592p2hijn510wy2gjpvqs7w-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187 in _multicall
File "/nix/store/whvjjgdmj592p2hijn510wy2gjpvqs7w-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87 in <lambda>
File "/nix/store/whvjjgdmj592p2hijn510wy2gjpvqs7w-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93 in _hookexec
File "/nix/store/whvjjgdmj592p2hijn510wy2gjpvqs7w-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286 in __call__
File "/nix/store/r7hg8phncbli7v4lygxpsq3qbirjc0b3-python3.7-pytest-5.4.3/lib/python3.7/site-packages/_pytest/config/__init__.py", line 125 in main
File "test.py", line 24 in <module>
/nix/store/d61m18vxxwqshv4vik4jw3i7a9d3sflx-stdenv-darwin/setup: line 1318: 77615 Segmentation fault: 11
/nix/store/i2fhj70arnf7d8h2scz5kmvwdi9809q4-python3-3.7.9/bin/python3.7 test.py --pyqt5 -k "not test_ImageItem and not test_ImageItem_axisorder   and not test_PlotCurveItem and not test_getArrayRegion   and not test_getArrayRegion_axisorder and not test_PolyLineROI"
```
