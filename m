From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fishnet fails to build: autoPatchelfHook could not satisfy dependency...
Date: Sat, 18 Sep 2021 08:27:08 +0000
Message-ID: <138377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138377
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fishnet` fails to build as: https://hydra.nixos.org/build/153115194

```
autoPatchelfHook could not satisfy dependency libm.so.5 wanted by /nix/store/k9hip2rz56r4m3hqv8ql1j3dqyxpwi3b-fishnet-assets-unstable-2020-03-27/share/fishnet-assets/stockfish-mv-freebsd-x86-64
autoPatchelfHook could not satisfy dependency libcxxrt.so.1 wanted by /nix/store/k9hip2rz56r4m3hqv8ql1j3dqyxpwi3b-fishnet-assets-unstable-2020-03-27/share/fishnet-assets/stockfish-mv-freebsd-x86-64
autoPatchelfHook could not satisfy dependency libstdc++.so.6 wanted by /nix/store/k9hip2rz56r4m3hqv8ql1j3dqyxpwi3b-fishnet-assets-unstable-2020-03-27/share/fishnet-assets/stockfish-mv-aarch64
autoPatchelfHook could not satisfy dependency libthr.so.3 wanted by /nix/store/k9hip2rz56r4m3hqv8ql1j3dqyxpwi3b-fishnet-assets-unstable-2020-03-27/share/fishnet-assets/stockfish-mv-freebsd-x86-64
autoPatchelfHook could not satisfy dependency libc++.so.1 wanted by /nix/store/k9hip2rz56r4m3hqv8ql1j3dqyxpwi3b-fishnet-assets-unstable-2020-03-27/share/fishnet-assets/stockfish-mv-freebsd-x86-64
autoPatchelfHook could not satisfy dependency ld-linux-aarch64.so.1 wanted by /nix/store/k9hip2rz56r4m3hqv8ql1j3dqyxpwi3b-fishnet-assets-unstable-2020-03-27/share/fishnet-assets/stockfish-mv-aarch64
autoPatchelfHook could not satisfy dependency libc.so.7 wanted by /nix/store/k9hip2rz56r4m3hqv8ql1j3dqyxpwi3b-fishnet-assets-unstable-2020-03-27/share/fishnet-assets/stockfish-mv-freebsd-x86-64
Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
builder for '/nix/store/i54yq05pk9fk0vbnacf8q8vqy595vhfa-fishnet-assets-unstable-2020-03-27.drv' failed with exit code 1
```

### Notify maintainers

@tu-maurice 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: fishnet
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138377
