From: "jamii" <jamii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aerc fails to start after install
Date: Tue, 12 Jan 2021 18:58:13 +0000
Message-ID: <109140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109140
X-GitHub-Login: jamii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
jamie@tome:~/nixpkgs$ aerc
Failed to load config: Unable to load default styleset: Can't find styleset "default" in any of [@SHAREDIR@/stylesets/]
```

This seems likely to be related to the nixpkgs patch with is supposed to substitute "@SHAREDIR@" with something else. 

**Notify maintainers**
@tadeokondrak 

**Metadata**
```
jamie@tome:~/nixpkgs$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/amv6b4qnld5j7vk37s0nrkwiyphg8vda-nix-info
copying path '/nix/store/amv6b4qnld5j7vk37s0nrkwiyphg8vda-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
/etc/os-release: line 3: arch: command not found
 - host os: `Linux 5.10.2-1-MANJARO-ARM, Manjaro-ARM, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(jamie): `"nixpkgs-21.03pre262186.e49e3a756b3"`
 - nixpkgs: `/home/jamie/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109140
