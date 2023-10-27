From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Fri, 27 Oct 2023 16:26:36 +0000
Message-ID: <222907.c1783190123@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#issuecomment-1783190123
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the attrset passed to `makeNeovimConfig` is passed on to the neovim wrapper so if you convert viml's customRC into lua and put it into `luaRcContent`, it should fix most tests. 
We should keep one test that checks the generated viml (sourced by init.lua) script though because most people will keep their viml.
