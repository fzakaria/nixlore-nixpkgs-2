From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.20.3 -> 1.20.4
Date: Tue, 02 Aug 2022 12:02:12 +0000
Message-ID: <184780.rc935491117@nixpkgs.nixlore.dev>
In-Reply-To: <184780.rc935487426@nixpkgs.nixlore.dev>
References: <184780@nixpkgs.nixlore.dev> <184780.rc935487426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184780#discussion_r935491117
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -4,13 +4,13 @@ let
> [...]
>          owner = "syncthing";
>          repo = "syncthing";
>          rev = "v${version}";
> -        hash = "sha256-8sxCTPFdf5VDysANUYqic6zq5gipTL6wmPXstJc+6bA=";
> +        hash = "sha256-umnlYvCtT+76Yer17T7ZvWJ5sUdXu+7kiRikrmWrIM8=";
>        };
>  
>        vendorSha256 = "sha256-CJFKY69Iz8GrVpvUdDveMQQFj6RXApfgYjP7B1wfgfo=";

That's correct. The `vendorSha256` didn't change.
