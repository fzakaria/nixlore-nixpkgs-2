From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: wrapper rewrite
Date: Thu, 02 Mar 2023 15:27:58 +0000
Message-ID: <219166.c1452057445@nixpkgs.nixlore.dev>
In-Reply-To: <219166@nixpkgs.nixlore.dev>
References: <219166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219166#issuecomment-1452057445
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gapp/Qt wrappers need build inputs

That is correct. However, we can emulate what they do via something similar to what we do in gnuradio:

https://github.com/NixOS/nixpkgs/blob/2e8194d47b7970f017f3d4e8896a605f62c69c95/pkgs/applications/radio/gnuradio/wrapper.nix#L52-L86

If you'd be willing to include such a change, I'm ready to work on it.
