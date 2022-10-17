From: "mgunyho" <mgunyho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tere: 1.2.0 -> 1.3.0
Date: Mon, 17 Oct 2022 06:32:50 +0000
Message-ID: <196177.rc996657521@nixpkgs.nixlore.dev>
In-Reply-To: <196177.rc996569969@nixpkgs.nixlore.dev>
References: <196177@nixpkgs.nixlore.dev> <196177.rc996569969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196177#discussion_r996657521
X-GitHub-Login: mgunyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tere/default.nix b/pkgs/tools/misc/tere/default.nix
> @@ -2,20 +2,16 @@
> [...]
>    };
>  
> -  cargoSha256 = "sha256-8qSikfsHX8xwBqSSxWwNbiOpXmfzwGTAOALPjxVHadc=";
> -
> -  # This test confirmed not working.
> -  # https://github.com/mgunyho/tere/issues/44
> -  cargoPatches = [ ./brokentest.patch ];
> +  cargoSha256 = "sha256-hMAxKijmlckkCtQZiC5ubaZQKU2m99gL/MkYoU7zQxU=";

Ah, yeah I suppose that config is ubuntu-specific. Do you know of a better/more cross-platform way to do this? Should I put the linker path somewhere in my global cargo config or something?
