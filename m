From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: update README
Date: Sun, 17 Jan 2021 10:27:49 +0000
Message-ID: <109594.c761767516@nixpkgs.nixlore.dev>
In-Reply-To: <109594@nixpkgs.nixlore.dev>
References: <109594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109594#issuecomment-761767516
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great! Thanks for doing it.

Another thing that comes to mind is that the current approach of wrapping a derivation is not as composable as it could be, for example it's harder to use with other derivation wrapping things like building haskell/python packages .
