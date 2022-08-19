From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generated haskell packages include incorrect dependencies
Date: Fri, 19 Aug 2022 11:52:23 +0000
Message-ID: <187430.c1220585211@nixpkgs.nixlore.dev>
In-Reply-To: <187430@nixpkgs.nixlore.dev>
References: <187430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187430#issuecomment-1220585211
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that it's a hard task to make a "just works solution", however in this case it looks like when generating the hackage nix expression it just doesn't put in the mangled version of the library but instead makes it depend on the non-mangled one which makes it really look like a bug instead of a missing feature.
