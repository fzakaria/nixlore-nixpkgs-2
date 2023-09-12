From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ipykernel: 6.25.2 -> 6.27.1
Date: Tue, 12 Sep 2023 14:56:37 +0000
Message-ID: <254751.rc1323174577@nixpkgs.nixlore.dev>
In-Reply-To: <254751.rc1323142677@nixpkgs.nixlore.dev>
References: <254751@nixpkgs.nixlore.dev> <254751.rc1323142677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254751#discussion_r1323174577
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipykernel/tests.nix b/pkgs/development/python-modules/ipykernel/tests.nix
> @@ -23,7 +25,10 @@ buildPythonPackage {
>      ipykernel
>      ipyparallel
>      nose

Nice ! I removed it :)

Still a few errors though:
```
ERROR ipykernel/tests/test_eventloop.py::test_asyncio_interrupt - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-8 ...
FAILED ipykernel/tests/test_embed_kernel.py::test_embed_kernel_func - DeprecationWarning: Passing unrecognized arguments to super(IPythonKernel)....
FAILED ipykernel/tests/test_kernelspec.py::test_install_kernelspec - traitlets.config.configurable.MultipleInstanceError: An incompatible siblin...
```
