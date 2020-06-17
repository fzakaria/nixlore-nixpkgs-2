From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.bleach: add missing dependency `packaging`
Date: Wed, 17 Jun 2020 16:11:17 +0000
Message-ID: <90678.c645470037@nixpkgs.nixlore.dev>
In-Reply-To: <90678@nixpkgs.nixlore.dev>
References: <90678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90678#issuecomment-645470037
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested, builds successfully on darwin, and also fixes the issue reported in #90629 with `nbconvert`.

I don't understand why `bleach` builds successfully on darwin with or without this patch, but does not build as a dependency of `nbconvert` without it. (see https://github.com/NixOS/nixpkgs/pull/90629#issuecomment-645467785)
