From: "m4dc4p" <m4dc4p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cabal/Haskell: Importing generated path module leads to large closure
Date: Fri, 18 Mar 2022 18:52:09 +0000
Message-ID: <164630.c1072706149@nixpkgs.nixlore.dev>
In-Reply-To: <164630@nixpkgs.nixlore.dev>
References: <164630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164630#issuecomment-1072706149
X-GitHub-Login: m4dc4p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought setting `enableSeparateDataOutput` to `true` might do it, but just learned that breaks the build if there is no data files defined.

Could cabal2nix be smart enough to recognize when `data-dir` or `data-files` are used and set the flag appropriately?
