From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.shellFor: fix value of NIX_GHC_DOCDIR
Date: Thu, 16 Dec 2021 16:31:03 +0000
Message-ID: <150968.c995979556@nixpkgs.nixlore.dev>
In-Reply-To: <150968@nixpkgs.nixlore.dev>
References: <150968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150968#issuecomment-995979556
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. That looks cool.

One thing though: I don‘t know what `lib.closePropagation` does. A short inquiry only resulted in the fact that it’s deprecated  … since at least 2009. (That’s what git blame on the function gives.) Do you think there is another solution?
