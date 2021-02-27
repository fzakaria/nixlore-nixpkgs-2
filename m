From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yara: 4.0.1 -> 4.0.5
Date: Sat, 27 Feb 2021 14:23:55 +0000
Message-ID: <114562.c787080403@nixpkgs.nixlore.dev>
In-Reply-To: <114562@nixpkgs.nixlore.dev>
References: <114562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114562#issuecomment-787080403
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114562` at 282f0f3a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- yara <https://gist.github.com/d7515f2575a0cc8155460a7c507e5c92>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/security/yara/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 114562` at 282f0f3a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- yara <https://gist.github.com/8001eeb43416fde7670fa4fbffd269bb>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/security/yara/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
