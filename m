From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.flask-compress: 1.8.0 -> 1.9.0
Date: Thu, 18 Feb 2021 02:41:18 +0000
Message-ID: <113541.c781002752@nixpkgs.nixlore.dev>
In-Reply-To: <113541@nixpkgs.nixlore.dev>
References: <113541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113541#issuecomment-781002752
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113541` at 1451dac9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages built:

- archivy <https://gist.github.com/416880fe10be48e6107364d7046aba15>
- flexget <https://gist.github.com/c16f36fb8035bb03baede3190bdd4495>
- gdbgui <https://gist.github.com/f703e45a4d34c6175ef97e9a5025b4b4>
- python37Packages.alerta-server <https://gist.github.com/b01b8263689d03fb9892d1ea69d458a6>
- python37Packages.dash <https://gist.github.com/eb1398bd2c2161f48097c15c3a73b50a>
- python37Packages.flask-compress <https://gist.github.com/f928a1f5061580ff3d42b9d077e528bc>
- python37Packages.runway-python <https://gist.github.com/e531b9ad44a88955141cbb9309bfc17b>
- python38Packages.alerta-server <https://gist.github.com/ea7f20556687f95750d5379c16b12748>
- python38Packages.dash <https://gist.github.com/c0b760dcfc1870420835aa2c9b103d56>
- python38Packages.flask-compress <https://gist.github.com/23938b4e9d6ec539c679eefb9578931c>
- python38Packages.runway-python <https://gist.github.com/31844db20553d0a90ff4ef30089838a3>
- python39Packages.alerta-server <https://gist.github.com/670d779638f4cf5d8223c20817527d26>
- python39Packages.dash <https://gist.github.com/4ee2cf9c02f54b782018e6fadd97079a>
- python39Packages.flask-compress <https://gist.github.com/7d1d296ec8014ea928a488805142cbcf>
- python39Packages.runway-python <https://gist.github.com/69e064c590321297b7d4f9abf4e04211>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-compress/default.nix:16:3:
```
   |
16 |   meta = with lib; {
   |   ^
```
