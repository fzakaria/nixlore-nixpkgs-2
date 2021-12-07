From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: add gre virtual interfaces
Date: Tue, 07 Dec 2021 15:46:26 +0000
Message-ID: <148637.rc764125847@nixpkgs.nixlore.dev>
In-Reply-To: <148637.rc763392367@nixpkgs.nixlore.dev>
References: <148637@nixpkgs.nixlore.dev> <148637.rc763392367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148637#discussion_r764125847
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -101,9 +101,6 @@ let
>              { address = "192.168.1.3"; prefixLength = 32; }
>              { address = "192.168.1.10"; prefixLength = 32; }
>            ];
> -          interfaces.eth2.ipv4.addresses = mkOverride 0 [
> -            { address = "192.168.2.2"; prefixLength = 24; }
> -          ];

Oops. Sorry that must have been while I was figuring out how the tests worked!  Should be reinstated now.
