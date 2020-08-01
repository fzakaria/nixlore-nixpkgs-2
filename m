From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python37Packages.onnx libstdc++.so.6: version `GLIBCXX_3.4.26' not found
Date: Sat, 01 Aug 2020 12:46:46 +0000
Message-ID: <94443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94443
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I am using the unstable branch.
When I try to import the onnx package in Python, I get the following error.
```
>>> import onnx
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/ln8r1m11ypy3a642g4vab9c06mqmpsdn-python3.7-onnx-1.7.0/lib/python3.7/site-packages/onnx/__init__.py", line 8, in <module>
    from .onnx_cpp2py_export import ONNX_ML
ImportError: /nix/store/6qx8ijrs82bnq60vp09pv46mdx4rnq9d-gcc-7.5.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.26' not found (required by /nix/store/ln8r1m11ypy3a642g4vab9c06mqmpsdn-python3.7-onnx-1.7.0/lib/python3.7/site-packages/onnx/onnx_cpp2py_export.cpython-37m-x86_64-linux-gnu.so)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94443
