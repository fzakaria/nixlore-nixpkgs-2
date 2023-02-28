From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python311Packages.ipython: 8.4.0 -> 8.11.0
Date: Tue, 28 Feb 2023 21:03:50 +0000
Message-ID: <218883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218883
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python311Packages.ipython: 8.4.0 -> 8.11.0

* Release: https://github.com/ipython/ipython/releases/tag/8.11.0

Targets `staging` because this package is broken there, errored as:
  > FAILED IPython/lib/tests/test_lexers.py::TestLexers::testIPythonLexer - AssertionError: Lists differ: [(Tok[78 chars] (Token.Name.Variable, '$HOME'...

Fixes:
- cmake-language-server
- python3.10-orjson
- tandoor-recipes
- python311Packages.slackclient
- [migraphx](https://hydra.nixos.org/build/210959081)
- home-assistant-component-tests.apple_tv
- nikola
- python3.10-cmaes
- python3.10-pdoc
- python3.10-dash
- python3.10-sagemaker
- python311Packages.myjwt
- **and a lot of other packages...**

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218883
base-commit: 3686005e6e370a7bb52a7d2288e89134ade78ed9
