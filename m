From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate Throth for dependency resolution
Date: Tue, 25 May 2021 20:22:11 +0000
Message-ID: <124344.c848233700@nixpkgs.nixlore.dev>
In-Reply-To: <124344@nixpkgs.nixlore.dev>
References: <124344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124344#issuecomment-848233700
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm of a very different opinion on this topic.

Namely that we'd try to avoid the entire idea of a global `pythonPackages` to the largest extent possible and let leaf packages lock their own dependencies.

I'm really not a fan of even attempting to make a huge mutually compatible package set since it's impossible to actually achieve.
