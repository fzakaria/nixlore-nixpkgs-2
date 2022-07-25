From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Use proper absolute path in haskell builds
Date: Mon, 25 Jul 2022 09:56:38 +0000
Message-ID: <182023.c1193834997@nixpkgs.nixlore.dev>
In-Reply-To: <182023@nixpkgs.nixlore.dev>
References: <182023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182023#issuecomment-1193834997
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout It's still not building because the hsthrift library is incredibly outdated and badly structured and has a lot of side-dependencies and non-cabal in-working-tree modifications during the build that make cabal2nix/callCabal2nix really unhappy.
I'm still trying to piece everything together to make it compile and got a fair bit in the right direction but it's a huge mess with a lot of additional patches to the project itself to make it build.
I don't think the current state would help anyone any further since [your comment+example](https://gist.github.com/cdepillabout/3be567c1ac4a70452cb59e0b928d64bc) already provided all that was necessary to make that particular quirk work.
