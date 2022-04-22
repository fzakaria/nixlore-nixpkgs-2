From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python310Packages.tpm2-pytss:_fix_build,_cleanu?= =?utf-8?q?p,_prepare_executing_t=E2=80=A6?=
Date: Fri, 22 Apr 2022 16:08:46 +0000
Message-ID: <169672.c1106659324@nixpkgs.nixlore.dev>
In-Reply-To: <169672@nixpkgs.nixlore.dev>
References: <169672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169672#issuecomment-1106659324
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 169672` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.tpm2-pytss
- python39Packages.tpm2-pytss
```bash
error: builder for '/nix/store/qi1gqb557qz9ks9j2ir7fqj6vwx23cld-python3.9-tpm2-pytss-1.1.0.drv' failed with exit code 1;
       last 10 log lines:
       >     execfile(build_file_name, mod_vars)
       >   File "/nix/store/33rg00y9r2ynqg0r64krqrfsmbcgl6ff-python3.9-cffi-1.15.0/lib/python3.9/site-packages/cffi/setuptools_ext.py", line 25, in execfile
       >     exec(code, glob, glob)
       >   File "scripts/libtss2_build.py", line 29, in <module>
       >     if not pkgconfig.installed("tss2-esys", ">=2.0.0"):
       >   File "/nix/store/yywqv93bq0wz51k98cn44kh9laigx99f-python3.9-pkgconfig-1.5.5/lib/python3.9/site-packages/pkgconfig/pkgconfig.py", line 201, in installed
       >     if not exists(package):
       >   File "/nix/store/yywqv93bq0wz51k98cn44kh9laigx99f-python3.9-pkgconfig-1.5.5/lib/python3.9/site-packages/pkgconfig/pkgconfig.py", line 96, in _wrapper
       >     raise EnvironmentError("pkg-config probably not installed: %r" % e)
       > OSError: pkg-config probably not installed: FileNotFoundError(2, 'No such file or directory')
```
