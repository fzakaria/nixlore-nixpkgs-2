From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-unstable: error: attribute 'passthru' at nixpkgs-unstable-21.03pre253014.6625284c397 already defined at ...
Date: Tue, 24 Nov 2020 21:49:24 +0000
Message-ID: <104680.c733252915@nixpkgs.nixlore.dev>
In-Reply-To: <104680@nixpkgs.nixlore.dev>
References: <104680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104680#issuecomment-733252915
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue is here. Should be easy enough to merge the duplicated passthrus
https://github.com/NixOS/nixpkgs/blob/919df81df148c244ca1bcf946997b76d95ff77e0/pkgs/development/compilers/openjdk/default.nix#L34
https://github.com/NixOS/nixpkgs/blob/919df81df148c244ca1bcf946997b76d95ff77e0/pkgs/development/compilers/openjdk/default.nix#L155
