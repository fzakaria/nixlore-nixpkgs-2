From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python packages depending on qt5, use qt514 while all-packages.nix defaults to qt515, causing incompatibilities.
Date: Wed, 07 Oct 2020 11:07:20 +0000
Message-ID: <99937.c704862858@nixpkgs.nixlore.dev>
In-Reply-To: <99937@nixpkgs.nixlore.dev>
References: <99937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99937#issuecomment-704862858
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applications can be overridden to use a different Qt, libraries cannot.

I don't know which one we should be using here. There was quite some confusion regarding the Qt versions, along with some incorrect commits (including mine) setting Qt versions for Python packages.

If we think the libraries should be built with 5.15, and overridden for certain applications, then that is of course fine, and we should remove this override.
