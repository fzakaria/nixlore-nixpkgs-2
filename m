From: "dark-ether" <dark-ether@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.gi-gtk: unbreak dependencies and package
Date: Tue, 13 Dec 2022 09:56:42 +0000
Message-ID: <205814.c1348090614@nixpkgs.nixlore.dev>
In-Reply-To: <205814@nixpkgs.nixlore.dev>
References: <205814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205814#issuecomment-1348090614
X-GitHub-Login: dark-ether
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i will be frank i have no idea, i just tried to use gi-gtk and saw the error was a clear missing x so i tried to add the dependency to see if it would build, and it did. it probably is worth investigating why it has more dependencies or at least why they aren't automatically picked up.
