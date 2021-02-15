From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does luajit's LUA_PATH not include ?;?.lua?
Date: Mon, 15 Feb 2021 11:33:59 +0000
Message-ID: <113110.c779162844@nixpkgs.nixlore.dev>
In-Reply-To: <113110@nixpkgs.nixlore.dev>
References: <113110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113110#issuecomment-779162844
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

its a bug I think. Tue LUA_PATH setup could be cleanupd/improved if you feel like it: https://github.com/teto/nixpkgs/blob/e87f466cc589698023c984446c0e26aa20fdc02b/pkgs/development/interpreters/lua-5/interpreter.nix#L24
