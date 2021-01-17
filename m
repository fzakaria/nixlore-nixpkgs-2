From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: update README
Date: Sun, 17 Jan 2021 15:41:23 +0000
Message-ID: <109594.c761832201@nixpkgs.nixlore.dev>
In-Reply-To: <109594@nixpkgs.nixlore.dev>
References: <109594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109594#issuecomment-761832201
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another thing that comes to mind is that the current approach of wrapping a derivation is not as composable as it could be, for example it's harder to use with other derivation wrapping things like building haskell/python packages .

Yes. I assume there'll be some more variants that fill in over time as people identify itches to scratch with it. In the interim, it's possible to just use the `resholve` package itself and directly invoke in the appropriate phase as needed.
