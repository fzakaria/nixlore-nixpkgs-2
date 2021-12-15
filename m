From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.shellFor creates invalid NIX_GHC_DOCDIR
Date: Wed, 15 Dec 2021 23:36:03 +0000
Message-ID: <150666.c995299603@nixpkgs.nixlore.dev>
In-Reply-To: <150666@nixpkgs.nixlore.dev>
References: <150666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150666#issuecomment-995299603
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the most straightforward solution we may set this variable only if withHoogle is set, and change its value. Not sure that it is safe, since its value is inspected by GHC itself.
