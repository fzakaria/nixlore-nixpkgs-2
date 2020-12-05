From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hyper has missing libraries
Date: Sat, 05 Dec 2020 11:51:07 +0000
Message-ID: <105961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105961
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
$ ldd /nix/store/6kqlskryk7a6cg9gl364l077p2503yaz-hyper-3.0.2/bin/hyper |grep not\ found
	libnode.so => not found
	libgtk-3.so.0 => not found
	libgdk-3.so.0 => not found
	libatk-bridge-2.0.so.0 => not found
	libffmpeg.so => not found
```

**To Reproduce**
```
nix-shell -p hyper --run hyper
```

**Notify maintainers**

@puffnfresh 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.11, NixOS, 21.03pre254279.6f0c00907bb (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201118_79aa7d9`
 - channels(wmertens): `"home-manager, nixpkgs-21.03pre255543.752b6a95db9"`
 - channels(root): `"nixos-21.03pre254279.6f0c00907bb, nixos-hardware"`
 - nixpkgs: `/home/wmertens/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: hyper
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105961
