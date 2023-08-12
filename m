From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many Haskell packages depend on GHC and GCC
Date: Sat, 12 Aug 2023 04:18:38 +0000
Message-ID: <248620.c1675680279@nixpkgs.nixlore.dev>
In-Reply-To: <248620@nixpkgs.nixlore.dev>
References: <248620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248620#issuecomment-1675680279
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would add that it is really not a problem for a library to depend on ghc because the only thing we use libraries for is to develop or compile with them and for that you need the compiler anyway. 

If on the other hand you want to install a binary, then you often don't want to include the compiler. For that there is justStaticExecutables or enableSeparateBinOutput which I personally prefer.
