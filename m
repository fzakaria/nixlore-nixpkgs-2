From: "fkarg" <fkarg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: crti.o: No such file or directory
Date: Thu, 04 Nov 2021 13:33:39 +0000
Message-ID: <144615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144615
X-GitHub-Login: fkarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the right place, but I'm honestly stumped at this point.

### Describe the bug
`pip install fava-investor` fails (even in a virtual environment) due to `ld`/`gcc` not finding `crti.o`. It [seems like the solution for debian](https://stackoverflow.com/questions/6329887/compiling-problems-cannot-find-crt1-o) is to `install gcc-multilib`. I have no idea what the corresponding package for `nix` would be.

### Steps To Reproduce
1. `pip install fava-investor`

### Expected behavior
Successful installation of the python package (in virtual environment or not). Also, a tool to map missing library files to `nix`-packages would be awesome.

I've only recently begun using `nix-shell`, so I'm not sure if that'd even be the way to go. Please do tell me, I'd like to get this to work.


### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.66, NixOS, 21.05.3915.95eed9b64ee (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.3915.95eed9b64ee"`
 - channels(pars): `"nixos-21.05.3990.372e59d2af7, nixpkgs-21.11pre327669.b67e752c29f"`
 - nixpkgs: `/home/pars/.nix-defexpr/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144615
