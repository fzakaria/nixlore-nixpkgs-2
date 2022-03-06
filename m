From: "erahhal" <erahhal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install python27Packages.virtualenv
Date: Sun, 06 Mar 2022 01:45:07 +0000
Message-ID: <162957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162957
X-GitHub-Login: erahhal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't install `python27Packages.virtualenv`.  Error is:

`error: pytest-asyncio-0.17.2 not supported for interpreter python2.7`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use unstable or trunk channel
2. add `python27` and `python27Packages.virtualenv` to your configuration 
3. run `nixos-rebuild switch`
4. note failure

### Expected behavior
Should install without failure
### Metadata
```console
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/xsgq8c5pg6lpjils5qvg67crrv6sy247-bash-interactive-5.1-p12-dev
copying path '/nix/store/xsgq8c5pg6lpjils5qvg67crrv6sy247-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.24, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - nixpkgs: `/nix/store/d9wpzgyjlpw1424kw2lyilah6690fnk3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162957
