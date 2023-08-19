From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: symlink manpages to the correct output directory
Date: Sat, 19 Aug 2023 04:11:58 +0000
Message-ID: <249932.c1684790393@nixpkgs.nixlore.dev>
In-Reply-To: <249932@nixpkgs.nixlore.dev>
References: <249932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249932#issuecomment-1684790393
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I shouldn't have merged. This isn't quite enough because we need directories like `$out/share/man/man1`. I pushed a fix to https://github.com/NixOS/nixpkgs/pull/249879
