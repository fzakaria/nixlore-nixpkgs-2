From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Tube archivist
Date: Tue, 26 Aug 2025 18:21:59 +0000
Message-ID: <248397.c3225245686@nixpkgs.nixlore.dev>
In-Reply-To: <248397@nixpkgs.nixlore.dev>
References: <248397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248397#issuecomment-3225245686
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve been able to get very close, with a [version](https://github.com/Skyb0rg007/packages/blob/main/NixOS/pkgs/tubearchivist.nix) in my personal repository.

The final hiccup is declarative configuration of an elasticsearch user and password. Tube Archivist won’t allow you to specify an empty ELASTIC_PASSWORD, and the `services.elasticsearch` options are lacking.
