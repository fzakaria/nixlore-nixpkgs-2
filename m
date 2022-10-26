From: "Panadestein" <Panadestein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.dbus-next fails to build
Date: Wed, 26 Oct 2022 19:32:27 +0000
Message-ID: <197408.c1292542230@nixpkgs.nixlore.dev>
In-Reply-To: <197408@nixpkgs.nixlore.dev>
References: <197408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197408#issuecomment-1292542230
X-GitHub-Login: Panadestein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow, the overlay proposed by @arjan-s worked. This reaches about the limits of my Nix knowledge, but maybe `python3Packages` is required instead of simply `python3`? Is the only difference I can notice.
