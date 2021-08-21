From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskcon: deprecate phases
Date: Sat, 21 Aug 2021 17:47:07 +0000
Message-ID: <134869.c903151656@nixpkgs.nixlore.dev>
In-Reply-To: <134869@nixpkgs.nixlore.dev>
References: <134869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134869#issuecomment-903151656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ nix-build -A python2Packages.deskcon
...
Executing setuptoolsBuildPhase
Traceback (most recent call last):
File "nix_run_setup", line 8, in <module>
exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
IOError: [Errno 2] No such file or directory: 'setup.py'
error: build of '/nix/store/3635ygwkgh91qprwxpbh5dq1862ndh04-python2.7-deskcon-0.3.drv' on 'ssh-ng://bill.r' failed: error: builder for '/nix/store/3635ygwkgh91qprwxpbh5dq1862ndh04-python2.7-deskcon-0.3.drv' failed with exit code 1;
last 10 log lines:
> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/unity/indicator-deskcon.svg
> patching sources
> configuring
> no configure script, doing nothing
> building
> Executing setuptoolsBuildPhase
> Traceback (most recent call last):
>   File "nix_run_setup", line 8, in <module>
>     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
> IOError: [Errno 2] No such file or directory: 'setup.py'
For full logs, run 'nix log /nix/store/3635ygwkgh91qprwxpbh5dq1862ndh04-python2.7-deskcon-0.3.drv'.
error: builder for '/nix/store/3635ygwkgh91qprwxpbh5dq1862ndh04-python2.7-deskcon-0.3.drv' failed with exit code 1
```
