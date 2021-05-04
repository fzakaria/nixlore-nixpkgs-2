From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodulemd: 2.12.0 -> 2.12.1
Date: Tue, 04 May 2021 07:11:52 +0000
Message-ID: <121659.c831730300@nixpkgs.nixlore.dev>
In-Reply-To: <121659@nixpkgs.nixlore.dev>
References: <121659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121659#issuecomment-831730300
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121659` at aea74391 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- libmodulemd

  5 packages built successfully:

- libdnf
- microdnf
- python38Packages.libmodulemd
- python39Packages.libmodulemd
- rpm-ostree

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libmodulemd/default.nix:73:5:
```
   |
73 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rpm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libmodulemd/default.nix:51:3:
```
   |
51 |   buildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 121659` at aea74391 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- libmodulemd

  5 packages built successfully:

- libdnf
- microdnf
- python38Packages.libmodulemd
- python39Packages.libmodulemd
- rpm-ostree
