From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python packages depending on qt5, use qt514 while all-packages.nix defaults to qt515, causing incompatibilities.
Date: Wed, 07 Oct 2020 12:08:38 +0000
Message-ID: <99937.c704891240@nixpkgs.nixlore.dev>
In-Reply-To: <99937@nixpkgs.nixlore.dev>
References: <99937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99937#issuecomment-704891240
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Applications can be overridden to use a different Qt, libraries cannot. – @FRidh 

Why? Because of Nixpkgs or because of the libraries themselves?
I think, in Nixpkgs you can override the qt version python libraries use, but only cleanly by overriding python.

> If we think the libraries should be built with 5.15, and overridden for certain applications, then that is of course fine, and we should remove this override.

If we think the libraries are compatible with 5.15. At least qtwebkit isn't, but this is a qt library anyway and it's probably best overridden for every application using it.
