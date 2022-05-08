From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `lmathx` and `lmpfrlib` Lua packages
Date: Sun, 08 May 2022 21:16:30 +0000
Message-ID: <171975.c1120488354@nixpkgs.nixlore.dev>
In-Reply-To: <171975@nixpkgs.nixlore.dev>
References: <171975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171975#issuecomment-1120488354
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve thought I wouldn’t clutter up the commit message with all Lua versions in existence so let’s trigger this manually

@ofborg build luaPackages.lmathx lua51Packages.lmathx lua53Packages.lmathx lua5_4.pkgs.lmathx
@ofborg build lua5_4.pkgs.lmpfrlib

(why is there no lua54Packages?)
