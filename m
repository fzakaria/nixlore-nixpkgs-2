From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Sat, 24 Sep 2022 09:42:44 +0000
Message-ID: <103997.c1256925755@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-1256925755
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Ruby packages seem to break when splitting "name" to "pname"+"version": https://github.com/NixOS/nixpkgs/issues/70171#issuecomment-559007480
The associated issue is closed, but I am worried the underlying issue is still not fixed.
