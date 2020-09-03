From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Thu, 03 Sep 2020 19:04:44 +0000
Message-ID: <95369.c686699341@nixpkgs.nixlore.dev>
In-Reply-To: <95369@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#issuecomment-686699341
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, monoidal-containers is as of last night broken on haskell-updates, I fixed that.

@GrahamcOfBorg build haskellPackages.monoidal-containers
@GrahamcOfBorg build hasura-graphql-engine
@GrahamcOfBorg build haskellPackages.graphql-parser
