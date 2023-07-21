From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mypy: 1.3.0 -> 1.4.1
Date: Fri, 21 Jul 2023 09:35:51 +0000
Message-ID: <244567.c1645298943@nixpkgs.nixlore.dev>
In-Reply-To: <244567@nixpkgs.nixlore.dev>
References: <244567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244567#issuecomment-1645298943
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retried today:

```
$ nix build --no-link github:NixOS/nixpkgs/pull/244567/merge#python310Packages.mypy -L
...
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testTypedPkgNoSitePkgsIgnoredImports
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testTypedPkgSimple
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testTypedPkgSimplePackageSearchPath
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testTypedPkg_config_nositepackages
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testTypedPkg_args_nositepackages
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testTypedPkgStubs
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testStubPrecedence
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testTypedPkgSimpleEditable
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testTypedPkgNamespaceImportFrom
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testTypedPkgNamespaceImportAs
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testTypedPkgNamespaceRegImport
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testPep561TestIncremental
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testTypedPkgNamespaceRegFromImportTwice
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testNamespacePkgWStubs
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testNamespacePkgWStubsWithNamespacePackagesFlag
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testTypedPkgNamespaceRegFromImportTwiceMissing
python3.10-mypy> FAILED mypy/test/testpep561.py::PEP561Suite::pep561.test::testTypedPkgNamespaceRegFromImportTwiceMissing2
python3.10-mypy> ==== 17 failed, 10862 passed, 332 skipped, 10 xfailed in 268.25s (0:04:28) =====
```
