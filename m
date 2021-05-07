From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] Update haskellPackages including a bump of Hackage and Stackage pin
Date: Fri, 07 May 2021 16:58:16 +0000
Message-ID: <121627.c834622160@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627#issuecomment-834622160
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging in master revealed a build error because the Haskell gi-gdkpixbuf is now to old for nixpkgs. 

https://hydra.nixos.org/build/142598263/nixlog

This means we need to update to haskell-gi 0.25.0

That’s a pickle I hope we can fix as much gi-* packages as possible before branch off. Not sure yet how bad this will propagate …

Anyways I need to hold of on the merge until this is fixed.
