From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fira-code: don't use variable font
Date: Mon, 17 May 2021 13:25:21 +0000
Message-ID: <123220.c842322476@nixpkgs.nixlore.dev>
In-Reply-To: <123220@nixpkgs.nixlore.dev>
References: <123220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123220#issuecomment-842322476
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a complete fix, I believe this would have to be reported upstream at [latex3/luaotfload](https://github.com/latex3/luaotfload). We could rename the file for Fira Code, but fixing it upstream would solve the problem for other fonts that may suffer from the same issue.

I'm not familiar with Lua but from a cursory look, it seems that luaotfload [rolls its own parser for font files][1] so any fixes would probably have to be made there.

[1]: https://github.com/latex3/luaotfload/blob/d3b03695412a7a8ff0c58fd630527370a47ae5c6/src/fontloader/misc/fontloader-font-otr.lua
