From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv unpacker cannot unpack .nar, .nar.gz, nar.xz
Date: Thu, 09 Sep 2021 16:41:16 +0000
Message-ID: <136931.c916262147@nixpkgs.nixlore.dev>
In-Reply-To: <136931@nixpkgs.nixlore.dev>
References: <136931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136931#issuecomment-916262147
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-store --restore` won't work in sandbox

Did you try it? It writes to the given path, not to the store afaik. If not, that would seem like an implementation error.

Regarding the small utility, I agree in principle, but if normal Nix can do it and it's already in the store, the extra cost is zero.

What's your use case for this functionality?
