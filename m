From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: Set `meta.mainProgram`
Date: Sat, 18 Mar 2023 12:23:44 +0000
Message-ID: <221840.c1474835328@nixpkgs.nixlore.dev>
In-Reply-To: <221840@nixpkgs.nixlore.dev>
References: <221840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221840#issuecomment-1474835328
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting side note:

`elixir-ls` has the same package naming fiasco but in reverse, since while it also does not set the `meta.mainProgram` attribute, the `/pkgs/development/beam-modules/elixir-ls/default.nix` is imported/`callPackage`-ed into `/pkgs/development/beam-modules/default.nix` as "elixir_ls".

I thought at some point there was an effort to try to replace underscores in package names with hyphens, but I could be misremembering. Either way, not sure what (if any) policy there is on it.
