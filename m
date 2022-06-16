From: "Birdthatcantfly" <Birdthatcantfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spidermonkey_91 can't be built on i686
Date: Thu, 16 Jun 2022 20:27:11 +0000
Message-ID: <177923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177923
X-GitHub-Login: Birdthatcantfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. ``` nix-build '<nixpkgs>' -A pkgsi686Linux.spidermonkey_91 ```
### Build log
```
In file included from Unified_cpp_js_src_jit9.cpp:11:
/build/firefox-91.10.0/js/src/jit/Recover.cpp:312:11: note: 'result' was declared here
  312 |   int32_t result;
      |           ^~~~~~
make[3]: Leaving directory '/build/firefox-91.10.0/obj/js/src'
make[3]: Leaving directory '/build/firefox-91.10.0/obj/js/src/jit'
    Finished release [optimized] target(s) in 2m 25s
/build/firefox-91.10.0/obj/_virtualenvs/common/bin/python -m mozbuild.action.check_binary --target --networking /build/firefox-91.10.0/obj/i686-unknown-linux-gnu/release/libjsrust.a
BUILDTASK {"argv": ["/build/firefox-91.10.0/python/mozbuild/mozbuild/action/check_binary.py", "--target", "--networking", "/build/firefox-91.10.0/obj/i686-unknown-linux-gnu/release/libjsrust.a"], "start": 1655410272.4902613, "end": 1655410272.5648446, "context": null}
make[3]: Leaving directory '/build/firefox-91.10.0/obj/js/src/rust'
make[2]: Leaving directory '/build/firefox-91.10.0/obj'
make[1]: *** [/build/firefox-91.10.0/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory '/build/firefox-91.10.0/obj'
make: *** [/build/firefox-91.10.0/config/rules.mk:355: default] Error 2
```
### Notify maintainers
@lostnet

### Metadata
```console
 - system: `"i686-linux"`
 - host os: `Linux 5.15.16-lqx2, NixOS, 22.11 (Raccoon), 22.11pre385606.01e4d1a67f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-stable-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177923
