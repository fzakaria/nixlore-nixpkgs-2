From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: use lua derivation if it exists
Date: Thu, 28 Jul 2022 10:34:52 +0000
Message-ID: <178180.c1197968200@nixpkgs.nixlore.dev>
In-Reply-To: <178180@nixpkgs.nixlore.dev>
References: <178180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178180#issuecomment-1197968200
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix can do better though. We can use the rockspec from the repo instead of the one from luarocks so it's not necessarily the issue.

I think this would be better done once the luarocks ecosystem is a bit more mature and there is a critical mass of people actually using it to manage their nvim plugins outside of nix. Project authors themselves will also have to keep the rockspec up-to-date. I just feel it's too much too early.

> Are you thinking about this folder ? it seems quite new and I wonder why it's in a "data" folder https://github.com/nvim-lua/plenary.nvim/tree/master/data/plenary/filetypes, I 'll look into it.

It's from at least Dec 2020 so it was already there when the rockspec was added but maybe the spec is missing something for it?
