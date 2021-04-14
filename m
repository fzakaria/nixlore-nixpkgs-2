From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Two copies of dylibbundler
Date: Wed, 14 Apr 2021 07:05:56 +0000
Message-ID: <119385.c819283044@nixpkgs.nixlore.dev>
In-Reply-To: <119385@nixpkgs.nixlore.dev>
References: <119385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119385#issuecomment-819283044
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You listed them in the wrong order, `pkgs/tools/misc/dylibbundler/default.nix` is by @alexfmpe and `pkgs/development/tools/misc/macdylibbundler/default.nix` is by me.

Embarrassing that I didn’t find the other one. Maybe because I was grepping for `macdylibbundler`, sorry for that.

Happy to yield maintainership to @alexfmpe, but if we remove mine, idallly include the change that makes it propagate the dependency on `otool` (See #103163 and subsequent refinements.)
