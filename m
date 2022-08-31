From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepmenu: init at 1.2.2
Date: Wed, 31 Aug 2022 14:57:10 +0000
Message-ID: <163667.c1233050653@nixpkgs.nixlore.dev>
In-Reply-To: <163667@nixpkgs.nixlore.dev>
References: <163667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163667#issuecomment-1233050653
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```log
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: keepmenu
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 883, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/xc6xfn9zny140sj0p9ii6ciyr4wa48wh-keepmenu-1.2.2/lib/python3.10/site-packages/keepmenu/__init__.py", line 104, in <module>
    reload_config()
  File "/nix/store/xc6xfn9zny140sj0p9ii6ciyr4wa48wh-keepmenu-1.2.2/lib/python3.10/site-packages/keepmenu/__init__.py", line 57, in reload_config
    with open(CONF_FILE, 'w', encoding=ENC) as conf_file:
FileNotFoundError: [Errno 2] No such file or directory: '/homeless-shelter/.config/keepmenu/config.ini'
error: builder for '/nix/store/yfmc2i4varfdc7xnh0744nx228zcji7j-keepmenu-1.2.2.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 883, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/xc6xfn9zny140sj0p9ii6ciyr4wa48wh-keepmenu-1.2.2/lib/python3.10/site-packages/keepmenu/__init__.py", line 104, in <module>
       >     reload_config()
       >   File "/nix/store/xc6xfn9zny140sj0p9ii6ciyr4wa48wh-keepmenu-1.2.2/lib/python3.10/site-packages/keepmenu/__init__.py", line 57, in reload_config
       >     with open(CONF_FILE, 'w', encoding=ENC) as conf_file:
       > FileNotFoundError: [Errno 2] No such file or directory: '/homeless-shelter/.config/keepmenu/config.ini'
       For full logs, run 'nix log /nix/store/yfmc2i4varfdc7xnh0744nx228zcji7j-keepmenu-1.2.2.drv'.
```
`check` and `pythonImportCheck` need a `.config/keepmenu/config.ini` file.
