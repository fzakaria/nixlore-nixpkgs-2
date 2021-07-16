From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.mysql-connector fails to install on macOS
Date: Fri, 16 Jul 2021 13:25:17 +0000
Message-ID: <130376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130376
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I try to setup python with [mysql-connector](https://search.nixos.org/packages?channel=21.05&show=python38Packages.mysql-connector&from=0&size=50&sort=relevance&query=mysql-connector). The build fails with
```
installing
Executing pipInstallPhase
/private/tmp/nix-build-python3.8-mysql-connector-8.0.24.drv-1/source/dist /private/tmp/nix-build-python3.8-mysql-connector-8.0.24.drv-1/source
ERROR: mysql_connector_python-8.0.24-cp38-cp38-macosx_11_0_x86_64.whl is not a supported wheel on this platform.
builder for '/nix/store/1icjz2rid3nxhi4qr5l3cl19k11mfnp2-python3.8-mysql-connector-8.0.24.drv' failed with exit code 1
error: build of '/nix/store/1icjz2rid3nxhi4qr5l3cl19k11mfnp2-python3.8-mysql-connector-8.0.24.drv' failed
```

**To Reproduce**
Run
```
nix-build -A python3Packages.mysql-connector
```

I'm not sure if this is an issue in `nixpkgs` or `mysql-connector` but installing `mysql-connector` with `pip` works fine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130376
