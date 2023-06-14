From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opendrop: missing openssl
Date: Wed, 14 Jun 2023 12:41:02 +0000
Message-ID: <237748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237748
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p opendrop
2. opendrop find

### Expected behavior

Application starts

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
```
shell ❯ opendrop find                                                                                                                                                                                                                 impure ❄ opendrop
Key file or certificate does not exist
Create new self-signed certificate in /home/pinpox/.opendrop/keys
Traceback (most recent call last):
  File "/nix/store/krvfss8rf9cvgj8rz3296hj49q0b7x8l-opendrop-0.13.0/bin/.opendrop-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/krvfss8rf9cvgj8rz3296hj49q0b7x8l-opendrop-0.13.0/lib/python3.10/site-packages/opendrop/cli.py", line 36, in main
    AirDropCli(sys.argv[1:])
  File "/nix/store/krvfss8rf9cvgj8rz3296hj49q0b7x8l-opendrop-0.13.0/lib/python3.10/site-packages/opendrop/cli.py", line 82, in __init__
    self.config = AirDropConfig(
  File "/nix/store/krvfss8rf9cvgj8rz3296hj49q0b7x8l-opendrop-0.13.0/lib/python3.10/site-packages/opendrop/config.py", line 119, in __init__
    self.create_default_key()
  File "/nix/store/krvfss8rf9cvgj8rz3296hj49q0b7x8l-opendrop-0.13.0/lib/python3.10/site-packages/opendrop/config.py", line 134, in create_default_key
    subprocess.run(
  File "/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/subprocess.py", line 503, in run
    with Popen(*popenargs, **kwargs) as process:
  File "/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/subprocess.py", line 971, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/subprocess.py", line 1863, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'openssl'
```
If this application has been deprecated in favor of an alternative let me know which one please.

### Notify maintainers

@wolfangaukang

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.30, NixOS, 23.11 (Tapir), 23.11.20230610.2195111`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `""`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237748
