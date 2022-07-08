From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LuaLaTeX luaotfload fails to find a font
Date: Fri, 08 Jul 2022 13:22:38 +0000
Message-ID: <180639.c1178984307@nixpkgs.nixlore.dev>
In-Reply-To: <180639@nixpkgs.nixlore.dev>
References: <180639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180639#issuecomment-1178984307
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding `export HOME=$(mktemp -d)`.

I'm not sure if it would be feasible to have those caches pre-populated. /cc @xworld21
