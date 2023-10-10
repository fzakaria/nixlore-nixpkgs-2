From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Tue, 10 Oct 2023 05:53:15 +0000
Message-ID: <258328.c1754435951@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#issuecomment-1754435951
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still unsure as to why ``torchWithRocm`` on python-3.11 does not detect ``setuptools`` correctly.
Is this something I even can or should fix here?
```console
python3.11-torch> Successfully preprocessed all matching files.
python3.11-torch> no configure script, doing nothing
python3.11-torch> building
python3.11-torch> Executing setuptoolsBuildPhase
python3.11-torch> Traceback (most recent call last):
python3.11-torch>   File "/build/source/setup.py", line 224, in <module>
python3.11-torch>     from setuptools import setup, Extension, find_packages
python3.11-torch> ModuleNotFoundError: No module named 'setuptools'
python3.11-torch> /nix/store/3pfjacvdg9f491lfqc9qb2d0nknx73fb-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
```
Related: #246250
