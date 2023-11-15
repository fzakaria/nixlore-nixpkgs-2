From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cabal/Haskell: Importing generated path module leads to large closure
Date: Wed, 15 Nov 2023 11:21:28 +0000
Message-ID: <164630.c1812332862@nixpkgs.nixlore.dev>
In-Reply-To: <164630@nixpkgs.nixlore.dev>
References: <164630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164630#issuecomment-1812332862
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I'm still hitting this issue with git-annex. Exploring the `nix-tree` revealed that almost every package has a 2.something GiB closure.
