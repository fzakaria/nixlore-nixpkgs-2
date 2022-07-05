From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Tue, 05 Jul 2022 12:49:12 +0000
Message-ID: <178171.c1175021575@nixpkgs.nixlore.dev>
In-Reply-To: <178171@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#issuecomment-1175021575
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue:

log
<pre><font color="#8B8A88">8:48:15%</font>** nix-build -E &apos;**
**let**
**  pkgs = import &lt;nixpkgs&gt; {};**
**in**
**  pkgs.fetchFromGitHub {**
**    owner = &quot;milahu&quot;;**
**    repo = &quot;gnumake-tokenpool&quot;;**
**    rev = &quot;4eb559ae323bef153cbe1d0a5e3496b377fb7856&quot;;**
**    sha256 = &quot;v3UqPi4fCnN86xmp4eOSz8IXNH70E8Kvvq6HVOiCiwk=&quot;;**
**  }**
**&apos;**
/nix/store/nqw44wdq34xd0klarc6li51lv8iyihiv-source
<font color="#26A269">0</font> kevinryzen:~/p/nixpkgs#8f482236935
<font color="#8B8A88">8:48:16%</font>** nix-build -A qt6.qtwebengine**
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
these 3 paths will be fetched (8.32 MiB download, 26.03 MiB unpacked):
  /nix/store/4xp79p3zg45ffiw6xmrpn33rm328i569-ffmpeg-4.4.1-dev
  /nix/store/53sb4zq7201bs5wg102yy03af26d67vd-ffmpeg-4.4.1
  /nix/store/l34rlzmpy1criasx6l0vjb63dfqvvj63-ffmpeg-4.4.1-bin
copying path &apos;/nix/store/53sb4zq7201bs5wg102yy03af26d67vd-ffmpeg-4.4.1&apos; from &apos;https://cache.nixos.org&apos;...
building &apos;/nix/store/x3hz687a372718w9qwp8qxxi8wkfvl14-ninja-tokenpool-unstable-2022-02-13.drv&apos;...
building &apos;/nix/store/40wc4c6y9gldy8vsx7swkgclih03p4hn-source.drv&apos;...
building &apos;/nix/store/83sj2lb3lc73g1hpgjj89qh53dbsfps8-qtbase-6.3.1.drv&apos;...
unpacking sources
unpacking source archive /nix/store/wgyxh790z2sqgk4mwk85m5x10cgjnbjm-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
bootstrapping ninja...

trying https://github.com/milahu/gnumake-tokenpool/archive/7eba965adfafa429333dd40d7d920085578185ba.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  105k    0  105k    0     0   328k      0 --:--:-- --:--:-- --:--:--  328k
unpacking source archive /build/7eba965adfafa429333dd40d7d920085578185ba.tar.gz
unpacking sources
unpacking source archive /nix/store/bja9gvymwqjilwb2r90c54dg4nbqxgac-qtbase-everywhere-src-6.3.1.tar.xz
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
error (ignored): <font color="#C01C28">**error:**</font> cannot unlink &apos;<font color="#A347BA">**/tmp/nix-build-qtbase-6.3.1.drv-0/qtbase-everywhere-src-6.3.1**</font>&apos;: <font color="#A347BA">**Directory not empty**</font>
<font color="#C01C28">**error:**</font> <font color="#A347BA">**1**</font> dependencies of derivation &apos;<font color="#A347BA">**/nix/store/kwcwnrhd9pw1cy46j3y9lzazk9d5sjrk-qtwebengine-6.3.1.drv**</font>&apos; failed to build
<font color="#C01C28">1</font> kevinryzen:~/p/nixpkgs#8f482236935
</pre>
