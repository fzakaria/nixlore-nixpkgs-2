From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pragha: init at 1.3.4
Date: Wed, 17 Feb 2021 02:08:11 +0000
Message-ID: <113356.c780245978@nixpkgs.nixlore.dev>
In-Reply-To: <113356@nixpkgs.nixlore.dev>
References: <113356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113356#issuecomment-780245978
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113356` at be0641e7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- pragha <https://gist.github.com/df450c04c5f0031d26225b1f9f9f2615>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/audio/pragha/default.nix:84:5:
```
   |
84 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/pragha/default.nix:83:5:
```
   |
83 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `gobject-introspection`.
Near pkgs/applications/audio/pragha/default.nix:6:3:
```
  |
6 |   gobject-introspection,
  |   ^
```
--------

Result of `nixpkgs-review pr 113356` at be0641e7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- pragha <https://gist.github.com/5a02b774198d9e59c42c70706c4902ce>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/audio/pragha/default.nix:84:5:
```
   |
84 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/pragha/default.nix:83:5:
```
   |
83 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `gobject-introspection`.
Near pkgs/applications/audio/pragha/default.nix:6:3:
```
  |
6 |   gobject-introspection,
  |   ^
```
