From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epgstation.updateScript: Fix eval and clean up
Date: Wed, 05 Oct 2022 21:14:11 +0000
Message-ID: <194648.r1132057086@nixpkgs.nixlore.dev>
In-Reply-To: <194648@nixpkgs.nixlore.dev>
References: <194648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194648#pullrequestreview-1132057086
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * gnused was not passed, use callPackage to prevent such issues in the future.

Oops, sorry, this part was my bad. Thank you for fixing that!

I forgot to test the update script after making that change while I was dealing with the fallout from the `nodePackages` update

As far as I'm concerned this PR is good and preserves the reason I added that line (though I don't personally use this package)
