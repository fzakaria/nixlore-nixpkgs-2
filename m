From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] elk7: 7.5.1 -> 7.10.2
Date: Mon, 30 Aug 2021 09:57:19 +0000
Message-ID: <136137.c908208489@nixpkgs.nixlore.dev>
In-Reply-To: <136137@nixpkgs.nixlore.dev>
References: <136137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136137#issuecomment-908208489
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry I don't check matrix when I'm trying to code.
You probably have to modify the hashes. replace those with empty version `""` or just modify one letter and it should try to rebuild those.
When a hash is not changed, even if the version hash changed sometimes nix will just use the version from the binary cache.
I'm going to connect on matrix in case there is anything else that is weird.
