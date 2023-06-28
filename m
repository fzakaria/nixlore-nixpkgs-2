From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.numpy: run tests correct so that actually fail the build
Date: Wed, 28 Jun 2023 21:03:04 +0000
Message-ID: <240409.c1612102167@nixpkgs.nixlore.dev>
In-Reply-To: <240409@nixpkgs.nixlore.dev>
References: <240409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240409#issuecomment-1612102167
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drafted, because we obviously cannot leave numpy in a failing state.

```
numpy> ERROR lib/python3.10/site-packages/numpy/core/tests/test_cython.py::test_is_timedelta64_object - subprocess.CalledProcessError: Command '['/nix/store/5a457g4zr7q11b4mz0ifc9...
numpy> ERROR lib/python3.10/site-packages/numpy/core/tests/test_cython.py::test_is_datetime64_object - subprocess.CalledProcessError: Command '['/nix/store/5a457g4zr7q11b4mz0ifc9...
numpy> ERROR lib/python3.10/site-packages/numpy/core/tests/test_cython.py::test_get_datetime64_value - subprocess.CalledProcessError: Command '['/nix/store/5a457g4zr7q11b4mz0ifc9...
numpy> ERROR lib/python3.10/site-packages/numpy/core/tests/test_cython.py::test_get_timedelta64_value - subprocess.CalledProcessError: Command '['/nix/store/5a457g4zr7q11b4mz0ifc9...
numpy> ERROR lib/python3.10/site-packages/numpy/core/tests/test_cython.py::test_get_datetime64_unit - subprocess.CalledProcessError: Command '['/nix/store/5a457g4zr7q11b4mz0ifc9...
numpy> ERROR lib/python3.10/site-packages/numpy/core/tests/test_cython.py::test_abstract_scalars - subprocess.CalledProcessError: Command '['/nix/store/5a457g4zr7q11b4mz0ifc9...
