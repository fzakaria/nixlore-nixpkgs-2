From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btcpayserver: 1.3.7 -> 1.4.3
Date: Sun, 06 Feb 2022 09:36:52 +0000
Message-ID: <157707.c1030786299@nixpkgs.nixlore.dev>
In-Reply-To: <157707@nixpkgs.nixlore.dev>
References: <157707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157707#issuecomment-1030786299
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NicolasDorier, altcoin support is [disabled by default](https://github.com/NixOS/nixpkgs/blob/bb96e481b317c770281c1bfd9e6face9bfe0888f/pkgs/applications/blockchains/btcpayserver/default.nix#L2) in nixpkgs. In nix-bitcoin, it's only [enabled](https://github.com/erikarvstedt/nix-bitcoin/blob/d959d5b5581a02b6faef30f876489ca1cf89c564/modules/btcpayserver.nix#L21) when liquid (lbtc) support is required.
