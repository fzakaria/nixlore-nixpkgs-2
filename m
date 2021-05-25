From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates: pretty-simple static cross build broken
Date: Tue, 25 May 2021 06:35:30 +0000
Message-ID: <124284.c847584133@nixpkgs.nixlore.dev>
In-Reply-To: <124284@nixpkgs.nixlore.dev>
References: <124284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124284#issuecomment-847584133
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, in ghci this error seems to happen when importing a module that is not loaded, not sure what it means in this context. If I had to guess, it has something to do with TemplateHaskell, which is not working in pkgsStatic (see https://github.com/NixOS/nixpkgs/issues/61575).
