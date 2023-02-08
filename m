From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Wed, 08 Feb 2023 23:14:57 +0000
Message-ID: <213896.c1423362866@nixpkgs.nixlore.dev>
In-Reply-To: <213896@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#issuecomment-1423362866
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your input @maralorn :-)

I'm not listed as an Agda maintainer but definitely care about this package a lot. Your suggestion sounds very reasonable to me, though I wouldn't claim to be exactly familiar about the nixpkgs Haskell ecosystem and hence my judgment shouldn't carry much weight.

In nixpkgs, we strive to always have a compatible set of Agda the compiler and the various Agda library in existence. It is conceivable that a new Agda version gets released which is incompatible with the latest released standard library. In this case we might need to hold Agda back. However, I expect this occurrence to be very rare; should it occur, it could be dealt with an exception. So to change the default to "always follow Hackage" seems good to me!
