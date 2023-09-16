From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boogie: 2.15.7 -> 3.0.4, move out of `dotnet-packages.nix`
Date: Sat, 16 Sep 2023 14:01:23 +0000
Message-ID: <255378.c1722236794@nixpkgs.nixlore.dev>
In-Reply-To: <255378@nixpkgs.nixlore.dev>
References: <255378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255378#issuecomment-1722236794
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yorickvP I've managed to define the alias in a different way, so that compatibility is preserved. Guess we can move it to `aliases.nix` when `dotnet-packages.nix` is removed.
