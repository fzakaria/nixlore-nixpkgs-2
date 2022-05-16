From: "JCoMcL" <JCoMcL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.cgal: init at unstable-20220516
Date: Mon, 16 May 2022 15:49:28 +0000
Message-ID: <173278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173278
X-GitHub-Login: JCoMcL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Package [CGAL](https://github.com/CGAL/cgal) SWIG bindings. The project also supports Java bindings though I've only packaged it for Python.
Let me know if the pakcage name ought to change, it could be any combination of:
- cgal_5
- cgal-python
- cgal-bindings
I just defaulted to the most succinct one

###### Things done

- Built on `x86_64-linux`
- Tested that module could be imported
- Tested some [example code](https://github.com/CGAL/cgal-swig-bindings/blob/main/examples/python/polygonal_triangulation.py)
- Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173278
base-commit: f5da52e7834f1eb5e0a685cedbac635c5b475538
