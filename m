From: "dimitrijer" <dimitrijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.janestreet: 0.15 -> 0.16
Date: Fri, 11 Aug 2023 21:00:05 +0000
Message-ID: <247022.c1675397568@nixpkgs.nixlore.dev>
In-Reply-To: <247022@nixpkgs.nixlore.dev>
References: <247022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247022#issuecomment-1675397568
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed hash for `ppx_accessor`, thanks!

I also moved `ppx_bap`, `bap` and `torch` under `janeStreet_0_15` scope. That way `callPackage` will pick up correct dependencies from the scope automatically. It's much more concise now.
