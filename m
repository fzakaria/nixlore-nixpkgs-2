From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets: unstable-2021-01-29 -> unstable-2021-03-08
Date: Mon, 08 Mar 2021 19:49:24 +0000
Message-ID: <115446.c793027373@nixpkgs.nixlore.dev>
In-Reply-To: <115446@nixpkgs.nixlore.dev>
References: <115446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115446#issuecomment-793027373
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115446` at 6beb35e3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- beetsExternalPlugins.check

  4 packages built:

- beets <https://gist.github.com/c77dfe5e68241faa78fcf396436fe81c>
- beetsExternalPlugins.alternatives <https://gist.github.com/3b5f0c6ad1de132400bf3fd71f659a6d>
- beetsExternalPlugins.copyartifacts <https://gist.github.com/2a61a275102738076c83254cb3f24a7c>
- beetsExternalPlugins.extrafiles <https://gist.github.com/c1d870f73ee68136a248c48ad78cfdaa>

  1 suggestion:

- warning: unused-argument

Unused argument: `liboggz`.
Near pkgs/tools/audio/beets/default.nix:35:35:
```
   |
35 | , enableCheck            ? false, liboggz
   |                                   ^
```
--------

Result of `nixpkgs-review pr 115446` at 6beb35e3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- beetsExternalPlugins.check

  4 packages built:

- beets <https://gist.github.com/1098e055777aad005dbdacae7765fdb5>
- beetsExternalPlugins.alternatives <https://gist.github.com/d4d0e742b94e86fb507401e23541fea1>
- beetsExternalPlugins.copyartifacts <https://gist.github.com/43a7cb8de33c1879b00e42bf5268bc94>
- beetsExternalPlugins.extrafiles <https://gist.github.com/223eb777ed7197ab7230d7d2c62137a4>

  1 suggestion:

- warning: unused-argument

Unused argument: `liboggz`.
Near pkgs/tools/audio/beets/default.nix:35:35:
```
   |
35 | , enableCheck            ? false, liboggz
   |                                   ^
```
