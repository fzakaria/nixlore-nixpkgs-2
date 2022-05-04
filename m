From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 22.0.4 -> 22.1.1
Date: Wed, 04 May 2022 19:06:48 +0000
Message-ID: <170003.c1117711468@nixpkgs.nixlore.dev>
In-Reply-To: <170003@nixpkgs.nixlore.dev>
References: <170003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170003#issuecomment-1117711468
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, looking at https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1079216766 that override was only required to avoid `meson.build:180:2: ERROR: Problem encountered: Mesa's main branch no longer has any "classic" drivers, use the "amber" branch instead.` and this is resolved since https://github.com/NixOS/nixpkgs/pull/161085.
https://nixos.wiki/wiki/OpenGL#Testing_Mesa_updates might also be of interest to you (but the existing approach might be preferable).
