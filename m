From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.deldir fails to build on Darwin
Date: Fri, 21 Oct 2022 01:13:35 +0000
Message-ID: <196940.c1286333920@nixpkgs.nixlore.dev>
In-Reply-To: <196940@nixpkgs.nixlore.dev>
References: <196940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196940#issuecomment-1286333920
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first key in the json file I attached is `rPackages.A3.x86_64-darwin`, and I can build it by executing `nix-build -E 'with (import ./. {}); rPackages.A3'` in the root nixpkgs dir. Hopefully a similar procedure works for all relevant packages without having the `.drv` files.
