From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.*.python3Packages.adblock does not build
Date: Sun, 06 Aug 2023 03:16:38 +0000
Message-ID: <247441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247441
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build -f . -L pkgsCross.aarch64-multiplatform.python3Packages.adblock
...
python3.10-adblock>     Finished release [optimized + debuginfo] target(s) in 1m 50s
python3.10-adblock> 📦 Built wheel for abi3 Python ≥ 3.7 to /build/source/target/wheels/adblock-0.6.0-cp37-abi3-linux_x86_64.whl
python3.10-adblock> Finished maturinBuildHook
python3.10-adblock> buildPhase completed in 1 minutes 51 seconds
python3.10-adblock> installing
python3.10-adblock> Executing pipInstallPhase
python3.10-adblock> /build/source/dist /build/source
python3.10-adblock> ERROR: adblock-0.6.0-cp37-abi3-linux_x86_64.whl is not a supported wheel on this platform.
error: build of '/nix/store/l8mnixpj73yc8yijy6xxp3y7x7j36d3j-python3.10-adblock-0.6.0-aarch64-unknown-linux-gnu.drv' on 'ssh://root@192.168.22.102' failed: builder for '/nix/store/l8mnixpj73yc8yijy6xxp3y7x7j36d3j-python3.10-adblock-0.6.0-aarch64-unknown-linux-gnu.drv' failed with exit code 1
error: builder for '/nix/store/l8mnixpj73yc8yijy6xxp3y7x7j36d3j-python3.10-adblock-0.6.0-aarch64-unknown-linux-gnu.drv' failed with exit code 1;
       last 10 log lines:
       >    Compiling adblock v0.6.0 (/build/source)
       >     Finished release [optimized + debuginfo] target(s) in 1m 50s
       > 📦 Built wheel for abi3 Python ≥ 3.7 to /build/source/target/wheels/adblock-0.6.0-cp37-abi3-linux_x86_64.whl
       > Finished maturinBuildHook
       > buildPhase completed in 1 minutes 51 seconds
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > ERROR: adblock-0.6.0-cp37-abi3-linux_x86_64.whl is not a supported wheel on this platform.
       >
       For full logs, run 'nix log /nix/store/l8mnixpj73yc8yijy6xxp3y7x7j36d3j-python3.10-adblock-0.6.0-aarch64-unknown-linux-gnu.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247441
