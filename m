From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: replace defunct git://github.com urls with https://
Date: Fri, 25 Mar 2022 13:05:18 +0000
Message-ID: <165691.c1079008947@nixpkgs.nixlore.dev>
In-Reply-To: <165691@nixpkgs.nixlore.dev>
References: <165691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165691#issuecomment-1079008947
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did update the url in maintainers/scripts/luarocks-packages.csv but did not run maintainers/scripts/update-luarocks-packages because that updates the version of many lua packages and still leaves the homepage for luafilesystem in pkgs/development/lua-modules/generated-packages.nix  with a git:// url. (see 51b5c740a7d31d95924b82c20959e2210231fbe2 for example).
