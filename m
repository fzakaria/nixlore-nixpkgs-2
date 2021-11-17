From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/mtp: init
Date: Wed, 17 Nov 2021 18:56:15 +0000
Message-ID: <146084.c971876781@nixpkgs.nixlore.dev>
In-Reply-To: <146084@nixpkgs.nixlore.dev>
References: <146084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146084#issuecomment-971876781
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whoops sorry, I Interpreted it to be fixed already and this was only to avoid similar situations in the future :)

Yeah, sadly it's not clear what caused the MTP regression in NixOS. Someone could use this test to run [`nix-bisect`](https://github.com/timokau/nix-bisect) and prove what caused the regression. But I don't know much about how to use `nix-bisect` and spent enough time making this test already. Perhaps on the weekend!
