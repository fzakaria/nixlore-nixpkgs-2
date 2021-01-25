From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: Enable libxkbregistry
Date: Mon, 25 Jan 2021 14:08:51 +0000
Message-ID: <110773.c766841064@nixpkgs.nixlore.dev>
In-Reply-To: <110773@nixpkgs.nixlore.dev>
References: <110773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110773#issuecomment-766841064
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a followup on #108004. We could e.g. do one of the following things:
- Merge this PR
- Ask upstream on their opinion how this should be packaged (as part of `libxkbcommon` or as a separate package)
- Close this PR and keep `libxkbregistry` unpackaged for now (until some new packages will depend on it)
  - But in this case we should probably add some notes to `pkgs/development/libraries/libxkbcommon/default.nix` for the next discussion

Some data regarding other Linux distributions:
- Repology currently doesn't return any package matches for `libxkbregistry` or `xkbregistry`
- At least the following distributions currently package `libxkbregistry` as part of their `libxkbcommon` package (like this PR): 
  - Alpine: https://pkgs.alpinelinux.org/contents?branch=edge&name=libxkbcommon&arch=x86_64&repo=main
  - Arch: https://archlinux.org/packages/extra/x86_64/libxkbcommon/
  - **Note:** I didn't check what the other distributions are doing (only Alpine and Arch)
