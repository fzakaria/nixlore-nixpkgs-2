From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ipykernel: 6.25.2 -> 6.27.1
Date: Tue, 07 Nov 2023 09:59:31 +0000
Message-ID: <254751.c1798180010@nixpkgs.nixlore.dev>
In-Reply-To: <254751@nixpkgs.nixlore.dev>
References: <254751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254751#issuecomment-1798180010
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated to the latest version (6.26.0) but still, the same tests fail:
```
ERROR tests/test_eventloop.py::test_asyncio_interrupt - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-8 ...
FAILED tests/test_embed_kernel.py::test_embed_kernel_func - DeprecationWarning: Passing unrecognized arguments to super(IPythonKernel)....
FAILED tests/test_kernelspec.py::test_install_kernelspec - traitlets.config.configurable.MultipleInstanceError: An incompatible siblin...
```
