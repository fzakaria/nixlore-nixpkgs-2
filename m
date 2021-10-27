From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arcan updates
Date: Wed, 27 Oct 2021 00:38:45 +0000
Message-ID: <143042.rc737019693@nixpkgs.nixlore.dev>
In-Reply-To: <143042.rc737014631@nixpkgs.nixlore.dev>
References: <143042@nixpkgs.nixlore.dev> <143042.rc737014631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143042#discussion_r737019693
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
> @@ -52,21 +52,21 @@ let
> [...]
>      repo = "arcan";
> -    rev = "525521177e4458199d7a57f8e6d37d41c04a988d";
> -    hash = "sha256-RsvTHPIvF9TeOfjPGcArptIiF9g42BfZkVMCbjJcXnE=";
> +    rev = "e0182b944152fbcb49f5c16932d38c05a9fb2680";
> +    hash = "sha256-4FodFuO51ehvyjH4YaF/xBY9dwA6cP/e6/BvEsH4w7U=";
>    };
>  
>    postUnpack = ''

Symlinking fails miserably - the building requires writable files.
I have tried this on the old times I wrote the derivation...
