From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginxModules.lua is broken.
Date: Mon, 05 Oct 2026 07:16:23 +0000
Message-ID: <227759.c5989882031@nixpkgs.nixlore.dev>
In-Reply-To: <227759@nixpkgs.nixlore.dev>
References: <227759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227759#issuecomment-5989882031
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those coming back here when `set_by_lua` calls started crashing: it seems that develkit is currently somehow broken, see https://github.com/vision5/ngx_devel_kit/issues/43

I didn't dig deeper on this one, but moved from `set_by_lua` to a `rewrite_by_lua_block` and dropped develkit
