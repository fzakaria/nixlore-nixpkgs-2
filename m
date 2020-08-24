From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Mon, 24 Aug 2020 11:50:53 +0000
Message-ID: <95863.c679080129@nixpkgs.nixlore.dev>
In-Reply-To: <95863@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#issuecomment-679080129
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drewrisinger I modified the PR.
>
> I tried following best practices from `https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/autotiling/default.nix`.
>
> One thing I couldn't do was use `fetchPypi` instead of `fetchFromGithub` as it produces the following error:
>
> ```
> Executing setuptoolsBuildPhase
> Traceback (most recent call last):
>   File "nix_run_setup", line 8, in <module>
>     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
>   File "setup.py", line 20, in <module>
>     with open_local(['requirements.txt']) as req:
>   File "setup.py", line 14, in open_local
>     return codecs.open(path, mode, encoding)
>   File "/nix/store/fjgnz0xfl04hsblsi4ym5y5akfh6mlmy-python3-3.8.5/lib/python3.8/codecs.py", line 905, in open
>     file = builtins.open(filename, mode, buffering)
> FileNotFoundError: [Errno 2] No such file or directory: '/build/pyLODE-2.8.3/requirements.txt'
> builder for '/nix/store/5ccdmbk2298755s4h1mg7q8qdiglfj81-pyLODE-2.8.3.drv' failed with exit code 1
> error: build of '/nix/store/5ccdmbk2298755s4h1mg7q8qdiglfj81-pyLODE-2.8.3.drv' failed
> ```
Thanks. I meant generally with respect to formatting & layout. I'll leave comments.
