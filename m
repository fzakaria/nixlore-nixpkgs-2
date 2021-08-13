From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: replace `fetchurl` with `fetchPypi`
Date: Fri, 13 Aug 2021 17:36:31 +0000
Message-ID: <133757.c898617108@nixpkgs.nixlore.dev>
In-Reply-To: <133757@nixpkgs.nixlore.dev>
References: <133757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133757#issuecomment-898617108
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nah, this is a bad idea. The tarball from pypi doesn't have `devscripts` which is required by `build_lazy_extractors`, and it also lacks the zsh completion script. The tarball from the official website is actually the best source.

I may contribute some patches to fix completion script location in the future though.
