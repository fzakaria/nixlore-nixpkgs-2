From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: osl (openshadinglanguage) fails to build: ...-llvm-7.1.0-dev/bin/llvm-as: No such file or directory
Date: Sat, 18 Sep 2021 07:32:54 +0000
Message-ID: <138373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138373
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`osl` fails to build as: https://hydra.nixos.org/build/153089021

```
[  2%] Generating llvm_ops.bc.cpp
/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/bash: /nix/store/115hrp5c8w2pm86n6b8fmas90zkwvdlm-llvm-7.1.0-dev/bin/llvm-as: No such file or directory
```

Seems to be a confusion between `out` / `dev` paths of `llvm_7`. Not sure where yet.

### Notify maintainers

@Hodapp87 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: osl
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138373
