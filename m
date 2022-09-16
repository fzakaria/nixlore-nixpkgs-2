From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Fri, 16 Sep 2022 11:33:28 +0000
Message-ID: <191171.c1249254072@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1249254072
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, a type system that is not checked is worth nothing.

That's false. It's useful documentation.

> Sacrificing soundness for performance reasons like we do at the moment is not an option.

If it were an actual policy, we would be quite limited in our compiler options for C++

Overloading OfBorg eval (which seems even harder to scale than builds) would be a much larger problem than what problems this change would solve.
