From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.numba: 0.51.0 -> 0.52.0
Date: Mon, 01 Mar 2021 15:52:44 +0000
Message-ID: <114572.rc584832113@nixpkgs.nixlore.dev>
In-Reply-To: <114572.patch.e714a4c37608@nixpkgs.nixlore.dev>
References: <114572@nixpkgs.nixlore.dev> <114572.patch.e714a4c37608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114572#discussion_r584832113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -11,14 +11,14 @@
>  }:
>  
>  buildPythonPackage rec {
> -  version = "0.51.2";
> +  version = "0.52.0";
>    pname = "numba";
>    # uses f-strings
>    disabled = pythonOlder "3.6";

```
builder for '/nix/store/kdjihdn27rcqyadj6j7fp6rlyfmi6x67-python3.9-numba-0.52.0.drv' failed with exit code 1; last 10 log lines:                                                              building                                                                                                                                                                                    Executing setuptoolsBuildPhase                                                                                                                                                              Traceback (most recent call last):                                                                                                                                                            File "/build/numba-0.52.0/nix_run_setup", line 8, in <module>                                                                                                                                 exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))                                                                                File "setup.py", line 50, in <module>                                                                                                                                                         _guard_py_ver()                                                                                                                                                                           File "setup.py", line 47, in _guard_py_ver                                                                                                                                                    raise RuntimeError(msg.format(cur_py, min_py, max_py))                                                                                                                                  RuntimeError: Cannot install on Python version 3.9.2; only versions >=3.6,<3.9 are supported.
```
