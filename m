From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsimd: Fix all test failures on all platforms
Date: Tue, 01 Aug 2023 14:15:02 +0000
Message-ID: <246546.c1660420822@nixpkgs.nixlore.dev>
In-Reply-To: <246546@nixpkgs.nixlore.dev>
References: <246546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246546#issuecomment-1660420822
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=========================== short test summary info ============================
ERROR lib/python3.10/site-packages/scipy/datasets/tests/test_data.py::TestDatasets::test_existence_all - OSError: [Errno 30] Read-only file system: '/homeless-shelter'
ERROR lib/python3.10/site-packages/scipy/datasets/tests/test_data.py::TestDatasets::test_ascent - OSError: [Errno 30] Read-only file system: '/homeless-shelter'
ERROR lib/python3.10/site-packages/scipy/datasets/tests/test_data.py::TestDatasets::test_face - OSError: [Errno 30] Read-only file system: '/homeless-shelter'
ERROR lib/python3.10/site-packages/scipy/datasets/tests/test_data.py::TestDatasets::test_electrocardiogram - OSError: [Errno 30] Read-only file system: '/homeless-shelter'
= 41984 passed, 2839 skipped, 135 xfailed, 10 xpassed, 4655 warnings, 4 errors in 110.83s (0:01:50) =
