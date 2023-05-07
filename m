From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: SimpleX chat smp server
Date: Sun, 07 May 2023 22:46:11 +0000
Message-ID: <229843.c1537557059@nixpkgs.nixlore.dev>
In-Reply-To: <229843@nixpkgs.nixlore.dev>
References: <229843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229843#issuecomment-1537557059
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest opening an issue upstream asking if they can release SimpleX to https://hackage.haskell.org/ (the upstream Hackage package repository).  Haskell packages that have been uploaded to https://hackage.haskell.org/ are automatically available in Nixpkgs, so they are much easier to maintain than Haskell packages not on https://hackage.haskell.org.

If upstream doesn't want to upload to Hackage, then you could package SimpleX similar to an existing Nixpkgs package like `hasura-graphql-engine` (and related packages) or `spago`.
