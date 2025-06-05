From: "pzant" <pzant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `weechat-otr` fails on nixpkgs-unstable (Python 3.10)
Date: Thu, 05 Jun 2025 18:50:11 +0000
Message-ID: <229690.c2945685143@nixpkgs.nixlore.dev>
In-Reply-To: <229690@nixpkgs.nixlore.dev>
References: <229690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229690#issuecomment-2945685143
X-GitHub-Login: pzant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
unpacking 1 channels...
building the system configuration...
error: builder for '/nix/store/1v31g2lwwqxg5yi6r618z8nvlid6i79n-python3.12-pycrypto-2.6.1-13.1.drv' failed with exit code 1;
       last 25 log lines:
       >         Please consider removing the following classifiers in favor of a SPDX license expression:
       >
       >         License :: Public Domain
       >
       >         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
       >         ********************************************************************************
       >
       > !!
       >   self._finalize_license_expression()
       > In file included from /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/include/python3.12/Python.h:87,
       >                  from src/_fastmath.c:31:
       > /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/include/python3.12/cpython/pytime.h:216:60: warning: ‘struct timespec’ declared inside parameter list will not be visible outside of this definition or declaration
       >   216 | PyAPI_FUNC(int) _PyTime_FromTimespec(_PyTime_t *tp, struct timespec *ts);
       >       |                                                            ^~~~~~~~
       > /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/include/python3.12/cpython/pytime.h:221:56: warning: ‘struct timespec’ declared inside parameter list will not be visible outside of this definition or declaration
       >   221 | PyAPI_FUNC(int) _PyTime_AsTimespec(_PyTime_t t, struct timespec *ts);
       >       |                                                        ^~~~~~~~
       > /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/include/python3.12/cpython/pytime.h:225:63: warning: ‘struct timespec’ declared inside parameter list will not be visible outside of this definition or declaration
       >   225 | PyAPI_FUNC(void) _PyTime_AsTimespec_clamp(_PyTime_t t, struct timespec *ts);
       >       |                                                               ^~~~~~~~
       > src/_fastmath.c:33:10: fatal error: longintrepr.h: No such file or directory
       >    33 | #include <longintrepr.h>                                /* for conversions */
       >       |          ^~~~~~~~~~~~~~~
       > compilation terminated.
       > error: command '/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/gcc' failed with exit code 1
       For full logs, run:
         nix log /nix/store/1v31g2lwwqxg5yi6r618z8nvlid6i79n-python3.12-pycrypto-2.6.1-13.1.drv
error: 1 dependencies of derivation '/nix/store/0rvh4a29jjf7ivciqg89sd3g0n2wkn5v-weechat-otr-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/minckp6dj353kpcal081vg8i08slih91-libpath.patch.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rjmf7n65rq7mj3qwa0jhk6dd73662kql-weechat-otr-1.9.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h1kgkr23h4aswiva3d899r2dyk53d7yn-weechat-headless.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dk1d3rml4m1351ahvs6g1hmzxdj9hgiz-weechat-bin-env-4.6.3.drv' failed to build
```
