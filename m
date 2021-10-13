From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stdenv: add sparc64 cross-compilation support
Date: Wed, 13 Oct 2021 06:09:05 +0000
Message-ID: <141451.c941953742@nixpkgs.nixlore.dev>
In-Reply-To: <141451@nixpkgs.nixlore.dev>
References: <141451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141451#issuecomment-941953742
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks great to me, I was able to build the cross bootstrap tools and cross-compile some basic packages. Once this is merged the cross-trunk job will start building cross bootstrap tools for this platform so we'll have the cross stdenv in the cache.

cc @NixOS/exotic-platform-maintainers
