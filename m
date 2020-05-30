From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: don't use generated luasocket
Date: Sat, 30 May 2020 13:23:16 +0000
Message-ID: <89145.c636330457@nixpkgs.nixlore.dev>
In-Reply-To: <89145@nixpkgs.nixlore.dev>
References: <89145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89145#issuecomment-636330457
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at the rockspec and contrary to luv's case, it doesn't seem to need any specific config. 
In principle I don't mind reverting the generated ones until we have declarative wrappers (that should solve many things: luv's is different there was no clear win) but I would like to understand what's the difference to possibly solve the generated one instead
@crypt0nauta is it possible that you diff both folders (generated vs manual) or try to investigate the issue ? you can override parts of the generated plugin in ./pkgs/development/lua-modules/overrides.nix if that helps
