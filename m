From: "jduan-highnote" <jduan-highnote@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python blackd not working
Date: Tue, 14 Feb 2023 17:20:19 +0000
Message-ID: <216346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216346
X-GitHub-Login: jduan-highnote
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I run blackd, it crashes:
```
$ blackd
Traceback (most recent call last):
  File "/nix/store/5xzx8q1zdg48z3sb31i693y27zpw2511-python3.10-black-22.10.0/bin/.blackd-wrapped", line 6, in <module>
    from blackd import patched_main
  File "/nix/store/5xzx8q1zdg48z3sb31i693y27zpw2511-python3.10-black-22.10.0/lib/python3.10/site-packages/blackd/__init__.py", line 14, in <module>
    raise ImportError(
ImportError: aiohttp dependency is not installed: No module named 'aiohttp'. Please re-install black with the '[d]' extra install to obtain aiohttp_cors: `pip install black[d]`
```
### Steps To Reproduce
See above

### Expected behavior
Blackd shouldn't crash. Btw, `black` runs just fine.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I'm using this channel: https://nixos.org/channels/nixpkgs-22.11-darwin

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(jduan): `"home-manager, nixpkgs-22.11-darwin"`
 - nixpkgs: `/Users/jduan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216346
