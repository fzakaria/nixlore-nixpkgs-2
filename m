From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server provides its own GHC in a devshell
Date: Sat, 15 Apr 2023 22:42:26 +0000
Message-ID: <225895.c1509991742@nixpkgs.nixlore.dev>
In-Reply-To: <225895@nixpkgs.nixlore.dev>
References: <225895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225895#issuecomment-1509991742
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deemp I mean `hpkgs.ghcWithPackages (ps: [ ps.acme-missiles ps.haskell-language-server])`.
