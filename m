From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update
Date: Mon, 29 Aug 2022 15:27:47 +0000
Message-ID: <185723.c1230474997@nixpkgs.nixlore.dev>
In-Reply-To: <185723@nixpkgs.nixlore.dev>
References: <185723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185723#issuecomment-1230474997
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason is that it happens during evaluation. So even --dry-run and similar queries will trigger it, but at that point we don't want them to happen.

@vcunat you mean fetchTarball is doing some external computation during eval while fetchZip doesnt ? even if you have a hash all set ? I have trouble finding info about this. @Scoder12 sry I sent you on the wrong track :'( but now you have merge rights on luarocks-nix it should be ok to swap fetchTarball with fetchZip.
