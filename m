From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _389-ds-base: 2.0.6 -> 2.0.7
Date: Tue, 20 Jul 2021 12:03:05 +0000
Message-ID: <130730.c883336844@nixpkgs.nixlore.dev>
In-Reply-To: <130730@nixpkgs.nixlore.dev>
References: <130730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130730#issuecomment-883336844
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130730` at 7cbd6817 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Near pkgs/servers/ldap/389/default.nix:154:3:
```
    |
154 |   meta = with lib; {
    |   ^
```
