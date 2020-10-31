From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndn-cxx: 0.6.3 -> 0.7.1
Date: Sat, 31 Oct 2020 19:13:23 +0000
Message-ID: <102248.c719975527@nixpkgs.nixlore.dev>
In-Reply-To: <102248@nixpkgs.nixlore.dev>
References: <102248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102248#issuecomment-719975527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102248` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ndn-cxx
```
unpacking sources
unpacking source archive /nix/store/fmd4zhhgh98qggk20yzb9a45nrk07m5p-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --prefix=/nix/store/2xlvvz7d447v8n6kk6ssif7b8fvmh6bq-ndn-cxx-0.7.1 --with-openssl=/nix/store/bid8wmf6fb5kg702ywnl7zjzh5158dnr-openssl-1.1.1g-dev --boost-includes=/nix/store/njymq44zr2yijwvlb5pc6d2blxpk5lak-boost-1.69.0-dev/include --boost-libs=/nix/store/5c1l3jplzwcs0k6adqvlksk46i62c8gi-boost-1.69.0/lib configure
Setting top to                           : /private/tmp/nix-build-ndn-cxx-0.7.1.drv-0/source
Setting out to                           : /private/tmp/nix-build-ndn-cxx-0.7.1.drv-0/source/build
Building static library                  : no
Building shared library                  : yes
Checking for 'clang++' (C++ compiler)    : clang++
Checking C++ compiler version            : 7.1.0
The version of Xcode you are using is too old.
The minimum supported Xcode version is 9.0.
(complete log in /private/tmp/nix-build-ndn-cxx-0.7.1.drv-0/source/build/config.log)
```
