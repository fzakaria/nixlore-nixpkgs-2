From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compiling nixos -> darwin gives infinite recursion error
Date: Wed, 14 Apr 2021 00:39:16 +0000
Message-ID: <107241.c819139852@nixpkgs.nixlore.dev>
In-Reply-To: <107241@nixpkgs.nixlore.dev>
References: <107241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107241#issuecomment-819139852
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My knowledge of the bootstrapping process is definitely limited, but isn't this line kind of intrinsically problematic?

https://github.com/NixOS/nixpkgs/blob/0656d546fb96e234d40136bfe9a229428ad78363/pkgs/development/compilers/llvm/7/default.nix#L5

Depending on things from the *next* stage is bound to result in loops, no?
