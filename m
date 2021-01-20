From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: Preserve versions
Date: Wed, 20 Jan 2021 12:09:07 +0000
Message-ID: <109815.c763561477@nixpkgs.nixlore.dev>
In-Reply-To: <109815@nixpkgs.nixlore.dev>
References: <109815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109815#issuecomment-763561477
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, this change is WAY more complicated than I expected. I thought you would add 3 lines that alias `ghc86x` to `ghc865`, etc. I did not expect that you would rewrite almost the entire file! Is there any reason why you did not choose the simple solution for providing these aliases?
