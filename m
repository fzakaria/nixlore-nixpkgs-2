From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages: regenerate with node2nix 1.9.0
Date: Fri, 22 Jan 2021 21:52:11 +0000
Message-ID: <110545.c765705319@nixpkgs.nixlore.dev>
In-Reply-To: <110545@nixpkgs.nixlore.dev>
References: <110545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110545#issuecomment-765705319
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of it is done. There are still a bunch of packages I could get some help with:

* I did not understand how to regenerate: `./pkgs/tools/graphics/ldgallery/viewer`
* `spacegun` does not build. I suspect it was already broken (because of a missing supplemental dependency: `node-pre-gyp`. I can fix this package, albeit with a work around. This package can more conveniently generated when this issue is implemented in a future node2nix release allowing you to easily deploy remote development projects: https://github.com/svanderburg/node2nix/issues/207
