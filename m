From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telepathy-glib: 0.24.1 -> 0.24.2
Date: Tue, 09 Mar 2021 22:26:48 +0000
Message-ID: <115620.c794539536@nixpkgs.nixlore.dev>
In-Reply-To: <115620@nixpkgs.nixlore.dev>
References: <115620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115620#issuecomment-794539536
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115620` at 28d3f548 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- telepathy-salut

  12 packages built:

- empathy <https://gist.github.com/106b2293b4cee57a7e33e26990ec0a50> (gnome3.empathy)
- gnome3.polari <https://gist.github.com/1ab55b1a82c388ebc73efd5960c17089>
- libsForQt5.telepathy <https://gist.github.com/d0177233ba5619f6ec80765d8b865c6c> (libsForQt515.telepathy ,plasma5Packages.telepathy)
- libsForQt512.telepathy <https://gist.github.com/51ff863d5a61daab7b34f2d99b2564cf>
- libsForQt514.telepathy <https://gist.github.com/7d62dcc0bb38aa747f9818b8df13b7d6>
- telepathy-farstream <https://gist.github.com/133b94167a998c8033a981f975a84655>
- telepathy-gabble <https://gist.github.com/c20c43062226e51736f1808db46d4ff0>
- telepathy-glib <https://gist.github.com/c25aa9612e3ecbc08691ef5d4c4f0066>
- telepathy-haze <https://gist.github.com/baa7ca22c6d7ef476121dd9f3a179ef5>
- telepathy-idle <https://gist.github.com/91b8438c32ea4511435c7864e1cb4610>
- telepathy-logger <https://gist.github.com/d8b6bfaddac9123af6aaba0464644c36>
- telepathy-mission-control <https://gist.github.com/cfb173403edca7308d1898b19c734ff2>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/telepathy/glib/default.nix:31:3:
```
   |
31 |   meta = with lib; {
   |   ^
```
