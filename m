From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QLCPlus build failed
Date: Wed, 31 Mar 2021 21:46:13 +0000
Message-ID: <118174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118174
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
QLCPlus can't build on nixos-unstable branch.

**To Reproduce**
Steps to reproduce the behavior:
1. Use `nixos-unstable` channel
2. `nix-env -i qlcplus`

**Screenshots**
```
g++ -Wl,-O1 -Wl,-rpath,/nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib -o sequence_test sequence_test.o mastertimer_stub.o moc_sequence_test.o moc_mastertimer_stub.o   -L../../src -L/nix/store/821fd1mbgf8036kmns0rdyaycgg3bc8y-libGL-1.3.2/lib -lqlcplusengine /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Gui.so /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Test.so /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Core.so -L/nix/store/q6fza5n00mfk12y3lz3lwcas4gswyaxx-libglvnd-1.3.2/lib -lGL -lpthread
g++ -Wl,-O1 -Wl,-rpath,/nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib -o script_test script_test.o mastertimer_stub.o moc_script_test.o moc_mastertimer_stub.o   -L../../src -L/nix/store/821fd1mbgf8036kmns0rdyaycgg3bc8y-libGL-1.3.2/lib -lqlcplusengine /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Gui.so /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Test.so /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Core.so -L/nix/store/q6fza5n00mfk12y3lz3lwcas4gswyaxx-libglvnd-1.3.2/lib -lGL -lpthread
make[3]: Leaving directory '/build/source/engine/test/sequence'
make[3]: Leaving directory '/build/source/engine/test/script'
g++ -Wl,-O1 -Wl,-rpath,/nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib -o scene_test scene_test.o mastertimer_stub.o moc_scene_test.o moc_mastertimer_stub.o   -L../../src -L/nix/store/821fd1mbgf8036kmns0rdyaycgg3bc8y-libGL-1.3.2/lib -lqlcplusengine /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Gui.so /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Test.so /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Core.so -L/nix/store/q6fza5n00mfk12y3lz3lwcas4gswyaxx-libglvnd-1.3.2/lib -lGL -lpthread
make[3]: Leaving directory '/build/source/engine/test/scene'
make[2]: Leaving directory '/build/source/engine/test'
make[1]: *** [Makefile:135: sub-test-make_first-ordered] Error 2
make[1]: Leaving directory '/build/source/engine'
make: *** [Makefile:98: sub-engine-make_first-ordered] Error 2
builder for '/nix/store/l9jsp2vaib9dcbacc7yxl19szqbxfv4m-qlcplus-4.12.3.drv' failed with exit code 2
error: build of '/nix/store/l9jsp2vaib9dcbacc7yxl19szqbxfv4m-qlcplus-4.12.3.drv' failed

```

**Notify maintainers**
@globin 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.107, NixOS, 21.05pre278406.d3f7e969b98 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(victor): `"nixos-21.05pre270709.6b1057b452c"`
 - channels(root): `"nixos-21.05pre278406.d3f7e969b98"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: qlcplus
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118174
