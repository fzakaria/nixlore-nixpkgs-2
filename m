From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.python310Packages.ifcopenshell: Out-of-date 210410 -> Latest Version.
Date: Tue, 23 Aug 2022 17:01:16 +0000
Message-ID: <188049.c1224351824@nixpkgs.nixlore.dev>
In-Reply-To: <188049@nixpkgs.nixlore.dev>
References: <188049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188049#issuecomment-1224351824
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://ifcopenshell.org/python

Linux
[IfcOpenShell-python for python 3.10 64bit Linux](https://s3.amazonaws.com/ifcopenshell-builds/ifcopenshell-python-31-v0.7.0-e508fb4-linux64.zip)

Installing the binary as derivation also gives an error.
```ShellSession
$ python
Python 3.10.6 (main, Aug  1 2022, 20:38:21) [GCC 11.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ifcopenshell
Traceback (most recent call last):
  File "/home/gp/ifcopenshell/__init__.py", line 54, in <module>
    from . import ifcopenshell_wrapper
  File "/home/gp/ifcopenshell/ifcopenshell_wrapper.py", line 13, in <module>
    from . import _ifcopenshell_wrapper
ImportError: libstdc++.so.6: cannot open shared object file: No such file or directory

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/home/gp/ifcopenshell/__init__.py", line 62, in <module>
    raise ImportError("IfcOpenShell not built for '%s'" % python_distribution)
ImportError: IfcOpenShell not built for 'linux/64bit/python3.10'
```
