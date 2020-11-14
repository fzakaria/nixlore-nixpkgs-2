From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mirage doesn't start in plasma DE - incompatible Qt version
Date: Sat, 14 Nov 2020 08:55:40 +0000
Message-ID: <95887.c727170568@nixpkgs.nixlore.dev>
In-Reply-To: <95887@nixpkgs.nixlore.dev>
References: <95887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95887#issuecomment-727170568
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on Gnome so I can't help much in testing. @ZerataX when you are on a kde session, what's the output of `env | grep QT` ? I tested that the package doesn't get inputs of incompatible qt versions so I suspect this is a bug in the plasma nixos module or your setup / environment.
