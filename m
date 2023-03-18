From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.luasnip: rename to LuaSnip
Date: Sat, 18 Mar 2023 16:32:16 +0000
Message-ID: <221781.c1474901043@nixpkgs.nixlore.dev>
In-Reply-To: <221781@nixpkgs.nixlore.dev>
References: <221781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221781#issuecomment-1474901043
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many workarounds for this problem. But I thought this is a mistake so I want to fix it upstream.

> The convention is to normalize packages to be lower case and kebab case

I'm not sure. There are some other examples and LuaSnip is the only one failed for me.

> I don't think lazyvim should rely on case sensitivity when cloning from github is not

Goog point. I'll also report this to lazy.nvim.
