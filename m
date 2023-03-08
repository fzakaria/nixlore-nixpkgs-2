From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse: stop considering armv8a able to execute armv7l
Date: Wed, 08 Mar 2023 12:43:15 +0000
Message-ID: <211950.c1460098175@nixpkgs.nixlore.dev>
In-Reply-To: <211950@nixpkgs.nixlore.dev>
References: <211950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211950#issuecomment-1460098175
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good points with respect to *not* backport. My only counter-point is your argument that the blast radius is contained to

> 
> Anything left to consider here? The only people this should affect are those who cross-compile to armv7l from aarch64.

which obviously is broken in stable.
