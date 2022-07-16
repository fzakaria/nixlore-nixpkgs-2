From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/release-cross.nix: add Hydra jobs for pkgsCross.platform.nixStatic
Date: Sat, 16 Jul 2022 19:11:13 +0000
Message-ID: <181151.c1186269094@nixpkgs.nixlore.dev>
In-Reply-To: <181151@nixpkgs.nixlore.dev>
References: <181151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181151#issuecomment-1186269094
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~If appropriate, I can add myself as `maintainer` for these new expressions.  I assume that means I'll get an email if the Hydra builds fail.  I would like that.~~

~~I tried doing that in the initial PR but the organization of `release-cross.nix` makes it really awkward to patch in new meta fields.  It more than doubled the number of lines of code touched.~~

Edit: apparently Hydra no longer sends any kind of notification to package `maintainers`. :frowning_face:
