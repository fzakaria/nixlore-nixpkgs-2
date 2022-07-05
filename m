From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Tue, 05 Jul 2022 12:33:08 +0000
Message-ID: <178171.c1175006520@nixpkgs.nixlore.dev>
In-Reply-To: <178171@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#issuecomment-1175006520
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get an error on 8f4822369353fb01eeebc58d00fbf9cb75f6324c

log
<pre><font color="#8B8A88">%</font>** nix-build -A qt6.qtwebengine**
these 12 derivations will be built:
  /nix/store/40wc4c6y9gldy8vsx7swkgclih03p4hn-source.drv
  /nix/store/83sj2lb3lc73g1hpgjj89qh53dbsfps8-qtbase-6.3.1.drv
  /nix/store/5nk779ghm8dygif8fkyi6ibg88ba2krd-qtserialport-6.3.1.drv
  /nix/store/x4sawdx3xzwxrf52nx9lwsghfs6dhm10-qtshadertools-6.3.1.drv
  /nix/store/cidc9vdjgyq2zi5jsjpf29fjp9cgm8ng-qtdeclarative-6.3.1.drv
  /nix/store/6arridv0q268jrh87ddj5f1nkgn3k0fq-qtpositioning-6.3.1.drv
  /nix/store/b1yfbdw04nfih0z668jm696glaim78kj-qtwebsockets-6.3.1.drv
  /nix/store/lv9g4pr6pydbrp83ylxl3qj0z7clnxk0-python3.9-gnumake-tokenpool-0.0.1.drv
  /nix/store/lzi42xh5y2r9vi49b3fb1q5fcsij7gbs-python3.9-nix-build-profiler-0.0.1.drv
  /nix/store/rx5h1zrdqlhk73j66q3d1y81rds1jn7c-qtwebchannel-6.3.1.drv
  /nix/store/x3hz687a372718w9qwp8qxxi8wkfvl14-ninja-tokenpool-unstable-2022-02-13.drv
  /nix/store/kwcwnrhd9pw1cy46j3y9lzazk9d5sjrk-qtwebengine-6.3.1.drv
these 15 paths will be fetched (24.15 MiB download, 98.48 MiB unpacked):
  /nix/store/0p53nw75f5ixvwzwv5xynbmkd56f4xx1-stoken-0.92
  /nix/store/46acy2byia8xb99z4addfrlrz4fq7kbs-pipewire-0.3.51-lib
  /nix/store/4xp79p3zg45ffiw6xmrpn33rm328i569-ffmpeg-4.4.1-dev
  /nix/store/5179ywqpvqlbfa2hasr1as74rq0ld4n2-networkmanager-1.38.0
  /nix/store/53sb4zq7201bs5wg102yy03af26d67vd-ffmpeg-4.4.1
  /nix/store/b633fhyfxcw95hybskdq15zdy3jsyhi0-pipewire-0.3.51-dev
  /nix/store/cw1nbvyxva8gqiazmwdif91vkh0q9p0p-libproxy-0.4.17
  /nix/store/l34rlzmpy1criasx6l0vjb63dfqvvj63-ffmpeg-4.4.1-bin
  /nix/store/mkzxyh06njyq485gavmvjcg67lzdqaqv-ffmpeg-4.4.1
  /nix/store/npqzzphxiwfhz3sshhx3vh2zp1x13hjm-SDL2-2.0.22
  /nix/store/q1xladjz5x2rzs3icr1y43ymn384g29b-pipewire-0.3.51
  /nix/store/vlclik0ciwfhplj06y9iv9py6h5n9594-gtk+3-3.24.34-dev
  /nix/store/wyl82a2pqhr2awwavbklh1cz16rhab2q-openconnect-8.20
  /nix/store/x38hs5vn93l68p2mw0i5xb535myz2p3k-libproxy-0.4.17-dev
  /nix/store/z61p740r7wld3rljzqknlj4jc2wp25hs-cups-2.4.2-dev
copying path &apos;/nix/store/z61p740r7wld3rljzqknlj4jc2wp25hs-cups-2.4.2-dev&apos; from &apos;https://cache.nixos.org&apos;...
copying path &apos;/nix/store/mkzxyh06njyq485gavmvjcg67lzdqaqv-ffmpeg-4.4.1&apos; from &apos;https://cache.nixos.org&apos;...
building &apos;/nix/store/x3hz687a372718w9qwp8qxxi8wkfvl14-ninja-tokenpool-unstable-2022-02-13.drv&apos;...
building &apos;/nix/store/40wc4c6y9gldy8vsx7swkgclih03p4hn-source.drv&apos;...
copying path &apos;/nix/store/0p53nw75f5ixvwzwv5xynbmkd56f4xx1-stoken-0.92&apos; from &apos;https://cache.nixos.org&apos;...
unpacking sources
unpacking source archive /nix/store/wgyxh790z2sqgk4mwk85m5x10cgjnbjm-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
bootstrapping ninja...
copying path &apos;/nix/store/vlclik0ciwfhplj06y9iv9py6h5n9594-gtk+3-3.24.34-dev&apos; from &apos;https://cache.nixos.org&apos;...
copying path &apos;/nix/store/wyl82a2pqhr2awwavbklh1cz16rhab2q-openconnect-8.20&apos; from &apos;https://cache.nixos.org&apos;...

trying https://github.com/milahu/gnumake-tokenpool/archive/7eba965adfafa429333dd40d7d920085578185ba.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
copying path &apos;/nix/store/5179ywqpvqlbfa2hasr1as74rq0ld4n2-networkmanager-1.38.0&apos; from &apos;https://cache.nixos.org&apos;...
100  105k  100  105k    0     0   321k      0 --:--:-- --:--:-- --:--:--  321k
unpacking source archive /build/7eba965adfafa429333dd40d7d920085578185ba.tar.gz
building &apos;/nix/store/lv9g4pr6pydbrp83ylxl3qj0z7clnxk0-python3.9-gnumake-tokenpool-0.0.1.drv&apos;...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/759126rs3vqw3abx68lsq3i9s5v1gm4s-source
do not know how to unpack source archive /nix/store/759126rs3vqw3abx68lsq3i9s5v1gm4s-source
<font color="#C01C28">**error:**</font> builder for &apos;<font color="#A347BA">**/nix/store/lv9g4pr6pydbrp83ylxl3qj0z7clnxk0-python3.9-gnumake-tokenpool-0.0.1.drv**</font>&apos; failed with exit code 1
<font color="#C01C28">**error:**</font> <font color="#A347BA">**1**</font> dependencies of derivation &apos;<font color="#A347BA">**/nix/store/lzi42xh5y2r9vi49b3fb1q5fcsij7gbs-python3.9-nix-build-profiler-0.0.1.drv**</font>&apos; failed to build
<font color="#C01C28">**error:**</font> <font color="#A347BA">**1**</font> dependencies of derivation &apos;<font color="#A347BA">**/nix/store/kwcwnrhd9pw1cy46j3y9lzazk9d5sjrk-qtwebengine-6.3.1.drv**</font>&apos; failed to build
</pre>
