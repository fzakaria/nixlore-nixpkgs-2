From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shebangs of some perl packages have several duplicates
Date: Thu, 18 Feb 2021 02:21:19 +0000
Message-ID: <113330.c780995117@nixpkgs.nixlore.dev>
In-Reply-To: <113330@nixpkgs.nixlore.dev>
References: <113330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113330#issuecomment-780995117
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try
```nix
perlPackages.PerlTidy.overrideAttrs (_: {
  args = [ "-e" ./builder.sh ];
})
```
