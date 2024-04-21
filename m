From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris-humble-cookies: init
Date: Sun, 21 Apr 2024 16:19:56 +0000
Message-ID: <259599.c2068123693@nixpkgs.nixlore.dev>
In-Reply-To: <259599@nixpkgs.nixlore.dev>
References: <259599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259599#issuecomment-2068123693
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ results/lutris-humble-cookies/bin/extract_cookies.py foobar
Traceback (most recent call last):
  File "/dev/shm/nixpkgs-review/pr-259599/results/lutris-humble-cookies/bin/extract_cookies.py", line 98, in <module>
    main()
  File "/nix/store/i8676bx7y122swbjjbkns2l4nfc8ipsz-python3-3.11.9-env/lib/python3.11/site-packages/click/core.py", line 1157, in __call__
    return self.main(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/i8676bx7y122swbjjbkns2l4nfc8ipsz-python3-3.11.9-env/lib/python3.11/site-packages/click/core.py", line 1078, in main
    rv = self.invoke(ctx)
         ^^^^^^^^^^^^^^^^
  File "/nix/store/i8676bx7y122swbjjbkns2l4nfc8ipsz-python3-3.11.9-env/lib/python3.11/site-packages/click/core.py", line 1434, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/i8676bx7y122swbjjbkns2l4nfc8ipsz-python3-3.11.9-env/lib/python3.11/site-packages/click/core.py", line 783, in invoke
    return __callback(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/dev/shm/nixpkgs-review/pr-259599/results/lutris-humble-cookies/bin/extract_cookies.py", line 93, in main
    shutil.copy(dbpath, temp.name)
  File "/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/lib/python3.11/shutil.py", line 431, in copy
    copyfile(src, dst, follow_symlinks=follow_symlinks)
  File "/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/lib/python3.11/shutil.py", line 235, in copyfile
    if _samefile(src, dst):
       ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/lib/python3.11/shutil.py", line 212, in _samefile
    return os.path.samefile(src, dst)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen genericpath>", line 100, in samefile
TypeError: stat: path should be string, bytes, os.PathLike or integer, not tuple
```
