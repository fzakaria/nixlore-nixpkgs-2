From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.update-nix-fetchgit: fix with hnix 0.13
Date: Sat, 22 May 2021 04:48:52 +0000
Message-ID: <123354.c846349423@nixpkgs.nixlore.dev>
In-Reply-To: <123354@nixpkgs.nixlore.dev>
References: <123354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123354#issuecomment-846349423
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although it builds with hnix 0.13, it just doesn't work and because the tests are disabled this wasn't caught. 

Can this be reverted for the time being and either an older hnix used or the package marked as broken, please?

I should probably add myself as a maintainer for this package too :D
