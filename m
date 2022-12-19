From: "dark-ether" <dark-ether@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.gi-gtk: unbreak dependencies and package
Date: Mon, 19 Dec 2022 13:49:39 +0000
Message-ID: <205814.c1357701679@nixpkgs.nixlore.dev>
In-Reply-To: <205814@nixpkgs.nixlore.dev>
References: <205814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205814#issuecomment-1357701679
X-GitHub-Login: dark-ether
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in which directory is the code for determining the build dependencies of a package? gi graphene is marked broken but the error it gives is similar to this one https://github.com/haskell-gi/haskell-gi/issues/308 and sure enough gi-graphene builds if in configuration we add  graphene as a build dependency
