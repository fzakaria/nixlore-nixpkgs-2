From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.flufl_i18n: 3.1.4 -> 3.1.5
Date: Sat, 20 Feb 2021 07:44:41 +0000
Message-ID: <113755.c782580746@nixpkgs.nixlore.dev>
In-Reply-To: <113755@nixpkgs.nixlore.dev>
References: <113755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113755#issuecomment-782580746
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113755` at c66d4ebf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- mailman
- python37Packages.flufl_i18n <https://gist.github.com/dabd0c7bcc00ec93dae0111cae56e593>
- python37Packages.mailman <https://gist.github.com/f227ddc920a865a095d5d4ba9fe3b3e6>
- python37Packages.mailman-hyperkitty <https://gist.github.com/4b6733ebc7801a8bd8fbe24ffdba5b1e>
- python38Packages.flufl_i18n <https://gist.github.com/c60a9feee7b694647fae3b6da6504284>
- python38Packages.mailman <https://gist.github.com/c27c476cbae7c11d5fd75f0d2fb9a841>
- python38Packages.mailman-hyperkitty <https://gist.github.com/ffcb8dfbdf86d99802f603e8d813332f>
- python39Packages.flufl_i18n <https://gist.github.com/111386af2b1866cecf7b0dc84c75fa78>
- python39Packages.mailman <https://gist.github.com/7b8a8beec12595968c0d5f7fb20b276a>
- python39Packages.mailman-hyperkitty <https://gist.github.com/c334c1e35acc7f8c2cfb9a69f8c3aad7>

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/development/python-modules/flufl/i18n.nix:9:3:
```
  |
9 |   doCheck = false;
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flufl/i18n.nix:9:3:
```
  |
9 |   doCheck = false;
  |   ^
```
