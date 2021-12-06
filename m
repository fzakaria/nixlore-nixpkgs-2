From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-compiler: init at 0.9
Date: Mon, 06 Dec 2021 08:23:43 +0000
Message-ID: <148774.c986542820@nixpkgs.nixlore.dev>
In-Reply-To: <148774@nixpkgs.nixlore.dev>
References: <148774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148774#issuecomment-986542820
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Shouldn't this be built from source?
> 
> Dependence on the state of sbt based tooling for nix. Do you have experience with building scala from source in nix? My impression with java-based packaging is that one does not gain much from a technical perspective.

Upon closer inspection, it seems quite limited indeed. `sbt` is packaged, but running `sbt compile` will attempt to download dependencies.

I guess it's fine then (and I suppose you're right on the second bit as well).
