From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to start, wrong permissions on bootstrap.tar.xz
Date: Wed, 30 Aug 2023 18:48:06 +0000
Message-ID: <251811.c1699673135@nixpkgs.nixlore.dev>
In-Reply-To: <251811@nixpkgs.nixlore.dev>
References: <251811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251811#issuecomment-1699673135
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by running `steam` again

https://github.com/NixOS/nixpkgs/blob/9e7b9ff8b5c00f4d9667d00dec7d9e1e836b6a79/pkgs/games/steam/fhsenv.nix#L51-L57
