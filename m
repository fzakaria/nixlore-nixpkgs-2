From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: 1.7.0.0 -> 1.8.0.0
Date: Wed, 21 Sep 2022 03:26:33 +0000
Message-ID: <191987.c1253158670@nixpkgs.nixlore.dev>
In-Reply-To: <191987@nixpkgs.nixlore.dev>
References: <191987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191987#issuecomment-1253158670
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

* Because of the linker errors I have resorted to figure out a build plan which is locally coherent for every ghc version.
* This way also got brittany to work on 8.8 and 8.10, stan is still no joy.

I am now satisfied with the quality of this PR and want to see hydra have a go at it.
