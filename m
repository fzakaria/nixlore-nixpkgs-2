From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.domeneshop: 0.4.2 -> 0.4.3
Date: Sun, 20 Nov 2022 19:01:49 +0000
Message-ID: <200681.c1321214967@nixpkgs.nixlore.dev>
In-Reply-To: <200681@nixpkgs.nixlore.dev>
References: <200681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200681#issuecomment-1321214967
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages still have `urllib3.optional-dependencies.secure` which has to be removed in the future. 

> runway-python

Is [patched out](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/runway-python/default.nix#L68-L73)

> tank-utility

Is [patched out](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/tank-utility/default.nix#L27-L31)

> selenium

I updated the package which solved it.
