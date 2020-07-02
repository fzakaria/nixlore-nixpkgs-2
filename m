From: "santiweight" <santiweight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "no C compiler provided for this platform" during compilation on MacOS
Date: Thu, 02 Jul 2020 05:21:32 +0000
Message-ID: <92006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92006
X-GitHub-Login: santiweight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

While compiling a ghcjs package, I receive the following call stack:

```
error: while evaluating the attribute 'propagatedBuildInputs' of the derivation 'frontend-0.1-js-unknown-ghcjs' at /nix/store/ws6z2fm6q4wpw89rygxvrh08g104ixzw-source/pkgs/stdenv/generic/make-derivation.nix:197:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'exploit-poker-0.1.0.0-js-unknown-ghcjs' at /nix/store/ws6z2fm6q4wpw89rygxvrh08g104ixzw-source/pkgs/stdenv/generic/make-derivation.nix:197:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'esqueleto-3.0.0-js-unknown-ghcjs' at /nix/store/ws6z2fm6q4wpw89rygxvrh08g104ixzw-source/pkgs/stdenv/generic/make-derivation.nix:197:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'monad-logger-0.3.30-js-unknown-ghcjs' at /nix/store/ws6z2fm6q4wpw89rygxvrh08g104ixzw-source/pkgs/stdenv/generic/make-derivation.nix:197:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'conduit-extra-1.3.4-js-unknown-ghcjs' at /nix/store/ws6z2fm6q4wpw89rygxvrh08g104ixzw-source/pkgs/stdenv/generic/make-derivation.nix:197:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'streaming-commons-0.2.1.1-js-unknown-ghcjs' at /nix/store/ws6z2fm6q4wpw89rygxvrh08g104ixzw-source/pkgs/stdenv/generic/make-derivation.nix:197:11:
while evaluating the attribute 'buildInputs' of the derivation 'zlib-0.6.2.1-js-unknown-ghcjs' at /nix/store/ws6z2fm6q4wpw89rygxvrh08g104ixzw-source/pkgs/stdenv/generic/make-derivation.nix:197:11:
while evaluating the attribute 'makeFlags' of the derivation 'zlib-1.2.11-js-unknown-ghcjs' at /nix/store/ws6z2fm6q4wpw89rygxvrh08g104ixzw-source/pkgs/stdenv/generic/make-derivation.nix:197:11:
while evaluating the attribute 'cc.targetPrefix' at /nix/store/ws6z2fm6q4wpw89rygxvrh08g104ixzw-source/pkgs/stdenv/generic/default.nix:158:14:
no C compiler provided for this platform
```

**Steps To Reproduce**

I'm not entirely sure, but on my computer, I just need to build any package on nix that requires a c compiler.

My OS is Catalina MacOS, version 10.15.5

**Expected behavior**

A C Compiler config should be found on Catalina/MacOS

**`nix-env --version` output**

nix-env (Nix) 2.3.6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92006
