From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: matrix-synapse
Date: Tue, 20 Jun 2023 14:25:43 +0000
Message-ID: <238765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238765
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Cross build matrix-synapse module for riscv64
`nix-build '<nixpkgs>' -A 'pkgsCross.riscv64.matrix-synapse'`

### Build log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing sphinx-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/z5xlvzj5cv83h9b9awr8m7i0d2rmvbcg-psycopg2-2.9.5.tar.gz
source root is psycopg2-2.9.5
setting SOURCE_DATE_EPOCH to timestamp 1666695949 of file psycopg2-2.9.5/setup.cfg
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
/nix/store/nzabhk30rnhh4vfj1xzgs3ncy73vj63c-python3.10-setuptools-65.3.0-riscv64-unknown-linux-gnu/lib/python3.10/site-packages/setuptools/config/setupcfg.py:508: SetuptoolsDeprec>
  warnings.warn(msg, warning_class)
running bdist_wheel
running build
running build_py
creating build
creating build/lib.linux-riscv64-cpython-310
creating build/lib.linux-riscv64-cpython-310/psycopg2
copying lib/_range.py -> build/lib.linux-riscv64-cpython-310/psycopg2
copying lib/errors.py -> build/lib.linux-riscv64-cpython-310/psycopg2
copying lib/__init__.py -> build/lib.linux-riscv64-cpython-310/psycopg2
copying lib/pool.py -> build/lib.linux-riscv64-cpython-310/psycopg2
copying lib/_ipaddress.py -> build/lib.linux-riscv64-cpython-310/psycopg2
copying lib/extras.py -> build/lib.linux-riscv64-cpython-310/psycopg2
copying lib/tz.py -> build/lib.linux-riscv64-cpython-310/psycopg2
copying lib/sql.py -> build/lib.linux-riscv64-cpython-310/psycopg2
copying lib/extensions.py -> build/lib.linux-riscv64-cpython-310/psycopg2
copying lib/_json.py -> build/lib.linux-riscv64-cpython-310/psycopg2
copying lib/errorcodes.py -> build/lib.linux-riscv64-cpython-310/psycopg2
running build_ext
building 'psycopg2._psycopg' extension
creating build/temp.linux-riscv64-cpython-310
creating build/temp.linux-riscv64-cpython-310/psycopg
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dr3qvgrbw90ws153027y1fs18cyybfnl-libxcrypt-riscv64-unknown-linux-gnu-4.4>
riscv64-unknown-linux-gnu-gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-riscv64-unknown-linux-gnu-1.2.13/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-r>
/nix/store/4pl7hf8798knp5bzcsp19k7v9xlccc4f-riscv64-unknown-linux-gnu-binutils-2.39/bin/riscv64-unknown-linux-gnu-ld: skipping incompatible /nix/store/8zl09j9nwag408h5shl03xx7mvkp>
/nix/store/4pl7hf8798knp5bzcsp19k7v9xlccc4f-riscv64-unknown-linux-gnu-binutils-2.39/bin/riscv64-unknown-linux-gnu-ld: cannot find -lpq: No such file or directory
/nix/store/4pl7hf8798knp5bzcsp19k7v9xlccc4f-riscv64-unknown-linux-gnu-binutils-2.39/bin/riscv64-unknown-linux-gnu-ld: skipping incompatible /nix/store/8zl09j9nwag408h5shl03xx7mvkp>
collect2: error: ld returned 1 exit status
error: command '/nix/store/yafzv0dk625g0ixlaw3vgv5rpq5vm3ji-riscv64-unknown-linux-gnu-stage-final-gcc-wrapper-11.3.0/bin/riscv64-unknown-linux-gnu-gcc' failed with exit code 1
lines 38-90/90 (END)

```
### Additional context

Trying to link wrong library.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.103, NixOS, 23.05 (Stoat), 23.05pre466479.19cf008bb18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238765
