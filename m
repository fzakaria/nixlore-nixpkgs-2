From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qgis broken in unstable
Date: Sun, 07 Aug 2022 19:18:50 +0000
Message-ID: <185585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185585
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build qgis

### Build log

https://gist.github.com/aij/303a40766d6c4d3017a5839b2d3ab41d

Relevant error:
```
[2149/6687] Generating 3d/sip_3dpart0.cpp, 3d/sip_3dpart1.cpp, 3d/sip_3dpart2.cpp, 3d/sip_3dpart3.cpp, 3d/sip_3dpart4.cpp, 3d/sip_3dpart5.cpp, 3d/sip_3dpart6.cpp, 3d/sip_3dpart7.cpp, 3d/sip_3dpart8.cpp, 3d/sip_3dpart9.cpp, 3d/sip_3dpart10.cpp, 3d/sip_3dpart11.cpp, 3d/sip_3dpart12.cpp, 3d/sip_3dpart13.cpp, 3d/sip_3dpart14.cpp, 3d/sip_3dpart15.cpp, 3d/sip_3dpart16.cpp, 3d/sip_3dpart17.cpp, 3d/sip_3dpart18.cpp
FAILED: python/3d/sip_3dpart0.cpp python/3d/sip_3dpart1.cpp python/3d/sip_3dpart2.cpp python/3d/sip_3dpart3.cpp python/3d/sip_3dpart4.cpp python/3d/sip_3dpart5.cpp python/3d/sip_3dpart6.cpp python/3d/sip_3dpart7.cpp python/3d/sip_3dpart8.cpp python/3d/sip_3dpart9.cpp python/3d/sip_3dpart10.cpp python/3d/sip_3dpart11.cpp python/3d/sip_3dpart12.cpp python/3d/sip_3dpart13.cpp python/3d/sip_3dpart14.cpp python/3d/sip_3dpart15.cpp python/3d/sip_3dpart16.cpp python/3d/sip_3dpart17.cpp python/3d/sip_3dpart18.cpp /build/source/build/python/3d/sip_3dpart0.cpp /build/source/build/python/3d/sip_3dpart1.cpp /build/source/build/python/3d/sip_3dpart2.cpp /build/source/build/python/3d/sip_3dpart3.cpp /build/source/build/python/3d/sip_3dpart4.cpp /build/source/build/python/3d/sip_3dpart5.cpp /build/source/build/python/3d/sip_3dpart6.cpp /build/source/build/python/3d/sip_3dpart7.cpp /build/source/build/python/3d/sip_3dpart8.cpp /build/source/build/python/3d/sip_3dpart9.cpp /build/source/build/python/3d/sip_3dpart10.cpp /build/source/build/python/3d/sip_3dpart11.cpp /build/source/build/python/3d/sip_3dpart12.cpp /build/source/build/python/3d/sip_3dpart13.cpp /build/source/build/python/3d/sip_3dpart14.cpp /build/source/build/python/3d/sip_3dpart15.cpp /build/source/build/python/3d/sip_3dpart16.cpp /build/source/build/python/3d/sip_3dpart17.cpp /build/source/build/python/3d/sip_3dpart18.cpp 
cd /build/source/build/python && /nix/store/s42gmjjg1gyg7f8s7nnjv0s3363f7gmx-cmake-3.23.2/bin/cmake -E echo && /nix/store/s42gmjjg1gyg7f8s7nnjv0s3363f7gmx-cmake-3.23.2/bin/cmake -E touch /build/source/build/python/3d/sip_3dpart0.cpp /build/source/build/python/3d/sip_3dpart1.cpp /build/source/build/python/3d/sip_3dpart2.cpp /build/source/build/python/3d/sip_3dpart3.cpp /build/source/build/python/3d/sip_3dpart4.cpp /build/source/build/python/3d/sip_3dpart5.cpp /build/source/build/python/3d/sip_3dpart6.cpp /build/source/build/python/3d/sip_3dpart7.cpp /build/source/build/python/3d/sip_3dpart8.cpp /build/source/build/python/3d/sip_3dpart9.cpp /build/source/build/python/3d/sip_3dpart10.cpp /build/source/build/python/3d/sip_3dpart11.cpp /build/source/build/python/3d/sip_3dpart12.cpp /build/source/build/python/3d/sip_3dpart13.cpp /build/source/build/python/3d/sip_3dpart14.cpp /build/source/build/python/3d/sip_3dpart15.cpp /build/source/build/python/3d/sip_3dpart16.cpp /build/source/build/python/3d/sip_3dpart17.cpp /build/source/build/python/3d/sip_3dpart18.cpp && /nix/store/dfx351shmdaxc5wjrmccq2ngib16g8k8-python3.10-sip-4.19.25/bin/sip -w -e -x ANDROID -x ARM -x VECTOR_MAPPED_TYPE -n PyQt5.sip -t Qt_5_15_0 -t WS_X11 -g -o -a /build/source/build/python/qgis.qgis3d.api -n PyQt5.sip -y /build/source/build/output/python/qgis/_qgis3d.pyi -j 19 -c /build/source/build/python/3d -I /build/source/build/python/3d -I /nix/store/6klvr3wid0ndxnhnxqir9jajav75qv52-python3.10-PyQt5-5.15.7/lib/python3.10/site-packages/PyQt5/bindings -I /build/source/python /build/source/build/python/3d/3d.sip

sip: /nix/store/6klvr3wid0ndxnhnxqir9jajav75qv52-python3.10-PyQt5-5.15.7/lib/python3.10/site-packages/PyQt5/bindings/QtCore/QtCoremod.sip:23: syntax error
```
### Additional context

Broke somewhere between nixpkgs `5516b991bcc4c7a786a7d7eb5bb4a1d8dae0031b` and `6a956ae44ae27e994977da70e94b47a121f7401b`

### Notify maintainers

@lsix @sikmir @erictapen @willcohen

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
ivan@tobati:~/nixops/aij/unstable$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.56, NixOS, 22.11 (Raccoon), 22.11.git.d2a4e79a6d07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos-21.11pre329341.9e70e9f732f"`
 - nixpkgs: `/etc/nixos/aij/unstable`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185585
