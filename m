From: "dzlandis" <dzlandis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libatomic.so.1 not found
Date: Wed, 03 Nov 2021 19:57:07 +0000
Message-ID: <142065.c959912062@nixpkgs.nixlore.dev>
In-Reply-To: <142065@nixpkgs.nixlore.dev>
References: <142065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142065#issuecomment-959912062
X-GitHub-Login: dzlandis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> where are you adding `gcc.cc.lib`

I'm actually just doing things through Replit's Nix system.
There's a replit.nix file which allows adding packages and so it looks like this:
```{ pkgs }: {
deps = [
    pkgs.nodejs-16_x
    pkgs.python39
    pkgs.gcc.cc.lib
	];
}
```
By all means though, I could be doing this completely wrong since I have very little knowledge about Nix in general so please let me know if that is the case.
