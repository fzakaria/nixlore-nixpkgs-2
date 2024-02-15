From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does luajit's LUA_PATH not include ?;?.lua?
Date: Thu, 15 Feb 2024 19:04:11 +0000
Message-ID: <113110.c1946991893@nixpkgs.nixlore.dev>
In-Reply-To: <113110@nixpkgs.nixlore.dev>
References: <113110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113110#issuecomment-1946991893
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, we should try to match the default path of lua, which includes `;./?.lua;./?/init.lua`, otherwise we might end up introducing other confusing bugs.
