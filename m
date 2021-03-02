From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.mmh3: 2.5.1 -> 3.0.0
Date: Tue, 02 Mar 2021 10:28:23 +0000
Message-ID: <114825.c788802359@nixpkgs.nixlore.dev>
In-Reply-To: <114825@nixpkgs.nixlore.dev>
References: <114825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114825#issuecomment-788802359
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114825` at 7b9dc4a4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built:

- appdaemon <https://gist.github.com/6170f67223ed756d2fff1dc51ad17f48>
- python37Packages.deepdiff <https://gist.github.com/7d14425cb9362a4b575ef740987f70a8>
- python37Packages.mmh3 <https://gist.github.com/73838b10c7da1a3ce2305bbf78d56096>
- python37Packages.pyatv <https://gist.github.com/06be0637e0547c40fd9e39637904a08e>
- python38Packages.deepdiff <https://gist.github.com/192fea5f5a3f5dd9c180a0b02e2e5679>
- python38Packages.mmh3 <https://gist.github.com/73df4d59c32d8c5ffd7b3160f890ca45>
- python38Packages.pyatv <https://gist.github.com/f3e7cc90efe935c60a68f7d400b224c3>
- python39Packages.deepdiff <https://gist.github.com/10698095c5791ae5270d2193359df01c>
- python39Packages.mmh3 <https://gist.github.com/e7f3b273f952eb061b39b3c4f9f7b408>
- python39Packages.pyatv <https://gist.github.com/4b45856a9c12fcfe12c524da5e5bbe2a>
- sublime-music <https://gist.github.com/0eb9a8fcdce9eff2e286a08dbe29f6e7>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/mmh3/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
