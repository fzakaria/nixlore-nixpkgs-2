From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add {pkgsMusl,pkgsStatic}.stdenv to build on hydra
Date: Wed, 03 Jun 2020 18:18:54 +0000
Message-ID: <89425.c638374796@nixpkgs.nixlore.dev>
In-Reply-To: <89425@nixpkgs.nixlore.dev>
References: <89425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89425#issuecomment-638374796
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think including all of these stdenv's (pkgsCross, pkgsMusl, pkgsStatic) in the main jobset would be useful. I don't think we need to have a ton of stuff in the cache, but building gcc takes so so long that this would help out a lot of people.
