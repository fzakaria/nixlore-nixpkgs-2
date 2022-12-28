From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua54Packages: set the alias
Date: Wed, 28 Dec 2022 19:55:16 +0000
Message-ID: <207862.c1366883829@nixpkgs.nixlore.dev>
In-Reply-To: <207862@nixpkgs.nixlore.dev>
References: <207862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207862#issuecomment-1366883829
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you use those (aka what 's the motivation) ? I wonder if we shoiuldn't rely on lua5_4.pkgs instead. The problem with those luaXXPackages is that they need to be redefined when the original set is modifed (via an overlay for instance).
