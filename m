From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnspeep: init at 0.1.2
Date: Sun, 08 Aug 2021 17:01:34 +0000
Message-ID: <133157.c894825839@nixpkgs.nixlore.dev>
In-Reply-To: <133157@nixpkgs.nixlore.dev>
References: <133157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133157#issuecomment-894825839
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133157` at fc71071f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dnspeep

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/security/dnspeep/default.nix:1:48:
```
  |
1 | { fetchFromGitHub, lib, libpcap, rustPlatform, stdenv }:
  |                                                ^
```
--------

Result of `nixpkgs-review pr 133157` at b4b82eee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dnspeep
