From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LuaLaTeX luaotfload fails to find a font
Date: Thu, 18 Jan 2024 20:26:17 +0000
Message-ID: <180639.c1899155185@nixpkgs.nixlore.dev>
In-Reply-To: <180639@nixpkgs.nixlore.dev>
References: <180639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180639#issuecomment-1899155185
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose we can reopen the issue as a feature request to pre-populate the font cache of luaotfload. I might discover it is not feasible, but at least we will know.

Did you discover anything? Would it suffice to compile a document which uses every font the user may be interested in, which might cause luatex to load those fonts into its cache?
