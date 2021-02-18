From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shebangs of some perl packages have several duplicates
Date: Thu, 18 Feb 2021 11:56:35 +0000
Message-ID: <113330.c781292222@nixpkgs.nixlore.dev>
In-Reply-To: <113330@nixpkgs.nixlore.dev>
References: <113330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113330#issuecomment-781292222
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also keep in mind `perl.withPackages` will **always** guarantee a nice and short `PERL5LIB` value, no matter how many dependencies are listed.

ping @stigtsp in case of additional advise.
