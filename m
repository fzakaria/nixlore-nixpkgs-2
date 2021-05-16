From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] haskell: update package set
Date: Sun, 16 May 2021 08:13:22 +0000
Message-ID: <122719.c841784738@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719#issuecomment-841784738
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pacien In commit 0293c964de9 I removed the `ldgallery` top-level job from our `haskell-updates` jobset, and instead made you the maintainer for the `haskellPackages.ldgallery-compiler` package.

My reasoning for this is that the nodejs portion of `ldgallery` was failing (as you can see in https://github.com/NixOS/nixpkgs/pull/122719#issuecomment-841765924), but we don't really care about that for this jobset.  We ideally want to only focus on Haskell packages.

You should still continue getting pings when `haskellPackages.ldgallery-compiler` fails to build on any platform, so hopefully this will be fine going forward.

_edit_: Although please feel free to send a PR if you're not happy with this!
