From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _389-ds-base: 1.3.9.1 -> 2.0.5
Date: Sat, 12 Jun 2021 04:39:48 +0000
Message-ID: <126641.c859997179@nixpkgs.nixlore.dev>
In-Reply-To: <126641@nixpkgs.nixlore.dev>
References: <126641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126641#issuecomment-859997179
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126641` at c7809bce run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- _389-ds-base

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rsync is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/ldap/389/default.nix:57:3:
```
   |
57 |   buildInputs = [
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/ldap/389/default.nix:155:3:
```
    |
155 |   meta = with lib; {
    |   ^
```
--------

Result of `nixpkgs-review pr 126641` at c7809bce run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- _389-ds-base
