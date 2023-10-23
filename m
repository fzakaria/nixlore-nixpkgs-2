From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersion.nix_2_3: Remove
Date: Mon, 23 Oct 2023 18:35:40 +0000
Message-ID: <204371.c1775787787@nixpkgs.nixlore.dev>
In-Reply-To: <204371@nixpkgs.nixlore.dev>
References: <204371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204371#issuecomment-1775787787
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because it is already implemented via libarchive and we don't need to redevelop it for a 15 (!) minor version old release.
> 
> Can we work together to get this PR finished instead of walking in circles?
> 
> I am personally like many others using a version which is a lot newer and it's useable. Maybe things are broken but I don't have the comparison, I don't know but I want to get this somewhere because German Internet is slow and downloading less for every nixos-unstable bump would be a pretty great benefit.
> 
> 

You'd download more with zstd, this was explained in the Discourse post. So it would worsen the situation.

It'd only benefit people like me with fast French Internet.

Under the presence of zstd in 2.3, removing it is NACK from me.
And anyway even pushing for zstd is its own question.
