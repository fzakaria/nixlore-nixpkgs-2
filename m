From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Thu, 24 Aug 2023 18:10:34 +0000
Message-ID: <225191.c1692187136@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1692187136
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alyssais
> 
>     1. Would this be a useful step towards obtaining a binary-free bootstrap of modern GNAT? 

Not really, we're still using a binary build of gnat here.

> If so, how far away are we from such a bootstrap? 

Very far it seems. I've recently learned that gnat has *never* been bootstrappable, even the first release required a pre-existing gnat compiler :exploding_head: . There's a project at the _very earliest_ of stages to try and bootstrap gnat (https://fossil.irvise.xyz/gnat-bootstrap/forum)
