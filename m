From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.luasnip: rename to LuaSnip
Date: Mon, 20 Mar 2023 05:07:51 +0000
Message-ID: <221781.c1475631334@nixpkgs.nixlore.dev>
In-Reply-To: <221781@nixpkgs.nixlore.dev>
References: <221781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221781#issuecomment-1475631334
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
(luasnip.overrideAttrs (_: { pname = "LuaSnip"; }))
```
This works.
