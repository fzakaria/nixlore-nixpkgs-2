From: "B1-Rabjerg" <B1-Rabjerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thonny: cant launch, "_tkinter.TclError: Can't find a usable tk.tcl"
Date: Mon, 15 May 2023 20:26:43 +0000
Message-ID: <232089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232089
X-GitHub-Login: B1-Rabjerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`thonny` fails to launch due to tkinter error, `_tkinter.TclError: Can't find a usable tk.tcl`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Using the current unstable channel.
2. Launch "Thonny" `nix run nixpkgs#thonny`
3. Launch fails.

### Expected behavior
Thonny launching and not crashing.

### Screenshots
```python
22:17:20.483 INFO    thonny: Thonny version: 4.0.2
22:17:20.483 INFO    thonny: cwd: /home/<user>/git/nix/nixpkgs
22:17:20.483 INFO    thonny: original argv: ['/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/bin/python3.10', '/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/bin/..thonny-wrapped-wrapped']
22:17:20.483 INFO    thonny: sys.executable: /nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/bin/python3.10
22:17:20.483 INFO    thonny: sys.argv: ['/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/bin/.thonny-wrapped']
22:17:20.483 INFO    thonny: sys.path: ['/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/bin', '/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/lib/python3.10/site-packages', '/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/site-packages', '/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages', '/nix/store/ylz3xaryjhskfjbwc2p069zv9q2b3jj8-python3.10-wheel-0.38.4/lib/python3.10/site-packages', '/nix/store/160pf9z6zz4abgv34lxapvh6dixja9pm-python3.10-pip-23.0.1/lib/python3.10/site-packages', '/nix/store/m5lgzjbsz01p3lwr29y7yzivv3lkfnga-python3.10-jedi-0.18.2/lib/python3.10/site-packages', '/nix/store/vr1px3j412kp0q24gwcg0qhg3nvqi0yz-python3.10-parso-0.8.3/lib/python3.10/site-packages', '/nix/store/7qj8k8vjz9r8bma4bmas7dnvad5xjar4-python3.10-pyserial-3.5/lib/python3.10/site-packages', '/nix/store/i2ly48jcjcrfk4lnfl38qgjhl64lhkkl-python3.10-tkinter-3.10.11/lib/python3.10/site-packages', '/nix/store/0jzsa5xz40zjswfijggla7w8s2m14r97-python3.10-docutils-0.19/lib/python3.10/site-packages', '/nix/store/77mhxn6zi1ja0xdn2s56b5k1gkxv8da6-python3.10-pylint-2.16.2/lib/python3.10/site-packages', '/nix/store/s2gqs7avpdc1h04hcgvx88flz5a6xqsi-python3.10-astroid-2.14.2/lib/python3.10/site-packages', '/nix/store/hdgs6azjlisq8kwvhvy0d27sn6711ly4-python3.10-lazy-object-proxy-1.9.0/lib/python3.10/site-packages', '/nix/store/7c4by9969fcm3xfjxg1whk84nnyfray8-python3.10-wrapt-1.14.1/lib/python3.10/site-packages', '/nix/store/yd2chfzz0bcw0xb7da0g1iy6izfbks0r-python3.10-typing-extensions-4.5.0/lib/python3.10/site-packages', '/nix/store/yqwvv4m3j4pj4z82zdgn3nyfa1r07ryl-python3.10-dill-0.3.6/lib/python3.10/site-packages', '/nix/store/8cwpgvcq11c0mwawwc4fhmyv6279q62m-python3.10-isort-5.12.0/lib/python3.10/site-packages', '/nix/store/pgj4hmyh402fd14wppzxhqg2cm2bpy1d-python3.10-mccabe-0.7.0/lib/python3.10/site-packages', '/nix/store/8qxwzcgyyrxyvj23l278zr7ylmbgf4r0-python3.10-platformdirs-3.0.0/lib/python3.10/site-packages', '/nix/store/6nilp8vxrpm4glbfd4dzl1fix7zbwlhk-python3.10-tomlkit-0.11.6/lib/python3.10/site-packages', '/nix/store/pd8imd1dlhh4h4qxwfm19n4cqhx2d83a-python3.10-tomli-2.0.1/lib/python3.10/site-packages', '/nix/store/fi29rijkzswz6mrjmvydadr9f7wa4khi-python3.10-mypy-1.0.1/lib/python3.10/site-packages', '/nix/store/dcmasw55zl77fh4dz8hpfb1wr4q1idlq-python3.10-mypy-extensions-0.4.3/lib/python3.10/site-packages', '/nix/store/3k3ymzshvjdrdrmvd579lhyja5w43g5d-python3.10-pyperclip-1.8.2/lib/python3.10/site-packages', '/nix/store/hni8j7j3lvkqgykpic318pmhpngqssn0-python3.10-asttokens-2.2.1/lib/python3.10/site-packages', '/nix/store/pbrzc0798laj1vndgjs0i3byjm3cgzcf-python3.10-six-1.16.0/lib/python3.10/site-packages', '/nix/store/pkgr71n4dy7h9lp00paf6k3llfa95ig0-python3.10-Send2Trash-1.8.1b0/lib/python3.10/site-packages', '/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python310.zip', '/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10', '/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/lib-dynload']
22:17:20.483 INFO    thonny: sys.flags: sys.flags(debug=0, inspect=0, interactive=0, optimize=0, dont_write_bytecode=0, no_user_site=1, no_site=0, ignore_environment=0, verbose=0, bytes_warning=0, quiet=0, hash_randomization=1, isolated=0, dev_mode=False, utf8_mode=0, warn_default_encoding=0, int_max_str_digits=-1)
Traceback (most recent call last):
  File "/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/lib/python3.10/site-packages/thonny/__init__.py", line 242, in launch
    _delegate_to_existing_instance(sys.argv[1:])
  File "/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/lib/python3.10/site-packages/thonny/__init__.py", line 329, in _delegate_to_existing_instance
    sock, secret = _create_client_socket()
  File "/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/lib/python3.10/site-packages/thonny/__init__.py", line 372, in _create_client_socket
    client_socket.connect(get_ipc_file_path())
ConnectionRefusedError: [Errno 111] Connection refused
ERROR:root:Internal launch or mainloop error
Traceback (most recent call last):
  File "/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/lib/python3.10/site-packages/thonny/__init__.py", line 255, in launch
    bench = workbench.Workbench()
  File "/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/lib/python3.10/site-packages/thonny/workbench.py", line 130, in __init__
    tk.Tk.__init__(self, className="Thonny")
  File "/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/tkinter/__init__.py", line 2299, in __init__
    self.tk = _tkinter.create(screenName, baseName, className, interactive, wantobjects, useTk, sync, use)
_tkinter.TclError: Can't find a usable tk.tcl in the following directories: 
    /nix/store/ax09cbfj991hn856w1pmk68mxbf6lcfl-tcl-8.6.13/lib/tcl8.6/tk8.6 /nix/store/ax09cbfj991hn856w1pmk68mxbf6lcfl-tcl-8.6.13/lib/tk8.6 /nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/tk8.6 /nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/tk8.6 /nix/store/lib/tk8.6 /nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/library



This probably means that tk wasn't installed properly.

Traceback (most recent call last):
  File "/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/lib/python3.10/site-packages/thonny/__init__.py", line 255, in launch
    bench = workbench.Workbench()
  File "/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/lib/python3.10/site-packages/thonny/workbench.py", line 130, in __init__
    tk.Tk.__init__(self, className="Thonny")
  File "/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/tkinter/__init__.py", line 2299, in __init__
    self.tk = _tkinter.create(screenName, baseName, className, interactive, wantobjects, useTk, sync, use)
_tkinter.TclError: Can't find a usable tk.tcl in the following directories: 
    /nix/store/ax09cbfj991hn856w1pmk68mxbf6lcfl-tcl-8.6.13/lib/tcl8.6/tk8.6 /nix/store/ax09cbfj991hn856w1pmk68mxbf6lcfl-tcl-8.6.13/lib/tk8.6 /nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/tk8.6 /nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/tk8.6 /nix/store/lib/tk8.6 /nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/library



This probably means that tk wasn't installed properly.


During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/bin/..thonny-wrapped-wrapped", line 9, in <module>
    sys.exit(launch())
  File "/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/lib/python3.10/site-packages/thonny/__init__.py", line 267, in launch
    dlg = ui_utils.LongTextDialog("Internal error", traceback.format_exc())
  File "/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/lib/python3.10/site-packages/thonny/ui_utils.py", line 1846, in __init__
    super().__init__(master=parent)
  File "/nix/store/0birhj8g84vf9dl4vjbs8wvbmbp4i228-thonny-4.0.2/lib/python3.10/site-packages/thonny/ui_utils.py", line 37, in __init__
    assert master
AssertionError

```
### Additional context

I tried building with python38 (fails due to Mathplotlib version) and python39 (same issue).

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.2, NixOS, 23.05 (Stoat), 23.05pre484581.0cb867999ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(<user>): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232089
