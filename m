From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Fri, 02 Aug 2024 20:49:55 +0000
Message-ID: <178717.c2266128742@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#issuecomment-2266128742
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `writeMultupleReferencesToFile` not duplicate e.g. `closureInfo`?

@SomeoneSerge, sorry that I made it wrong. `"${pkgs.writeClosure paths}"` *is* a duplication of `"${pkgs.closureInfo paths}"`.

I didn't realize that the whole closure of `pkgs.linux` is only itself.
