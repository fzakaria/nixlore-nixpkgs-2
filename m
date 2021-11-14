From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parquet-tools: init at 0.2.9
Date: Sun, 14 Nov 2021 20:53:38 +0000
Message-ID: <142562.c968361512@nixpkgs.nixlore.dev>
In-Reply-To: <142562@nixpkgs.nixlore.dev>
References: <142562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142562#issuecomment-968361512
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a following runtime error on darwin:
```
 parquet-tools 
Traceback (most recent call last):
  File "/nix/store/a2vf0h1sfzsfbm42bi524qzqyxykdy62-python3.9-parquet-tools-0.2.9/bin/.parquet-tools-wrapped", line 6, in <module>
    from parquet_tools.cli import main
  File "/nix/store/5k8ry64svlp23hpypbzpp8ic5i1q2abi-python3.8-parquet-tools-0.2.9/lib/python3.8/site-packages/parquet_tools/cli.py", line 2, in <module>
    from parquet_tools.commands import show, csv, inspect
  File "/nix/store/5k8ry64svlp23hpypbzpp8ic5i1q2abi-python3.8-parquet-tools-0.2.9/lib/python3.8/site-packages/parquet_tools/commands/show.py", line 6, in <module>
    import pandas as pd
  File "/nix/store/mprs63r6bq9a65wa2r3a47lla98xlvg3-python3.8-pandas-1.3.3/lib/python3.8/site-packages/pandas/__init__.py", line 16, in <module>
    raise ImportError(
ImportError: Unable to import required dependencies:
numpy: 

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.

We have compiled some common reasons and troubleshooting tips at:

    https://numpy.org/devdocs/user/troubleshooting-importerror.html

Please note and check the following:

  * The Python version is: Python3.9 from "/nix/store/lrw7ifwnpz7rskfkphq9mj9fwm5i9ldc-python3-3.9.6/bin/python3.9"
  * The NumPy version is: "1.21.2"

and make sure that they are the versions you expect.
Please carefully study the documentation linked above for further help.

Original error was: No module named 'numpy.core._multiarray_umath'
```
