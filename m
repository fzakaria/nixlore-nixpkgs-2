From: "tmcl" <tmcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages fourmolu 0.10.0.0 -> 0.10.1.0
Date: Tue, 18 Apr 2023 12:49:13 +0000
Message-ID: <226836.c1513064100@nixpkgs.nixlore.dev>
In-Reply-To: <226836@nixpkgs.nixlore.dev>
References: <226836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226836#issuecomment-1513064100
X-GitHub-Login: tmcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @cdepillabout. I have rebased it but I hope I haven't accidentally pinged the wrong people by doing it.

I can confirm that haskell.packages.ghc944.haskell-language-server and  haskell.packages.ghc92.haskell-language-server successfully built with this change before I rebased. But post rebase I'm getting a spurious error 'error: Check if 'bad bounds' was resolved in lucid 2.11.20230408 and update or remove this' and a requirement to rebuild GHC, I don't know if there's any cache available?
