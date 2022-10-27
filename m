From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add opensearch package and module
Date: Thu, 27 Oct 2022 21:39:39 +0000
Message-ID: <197800.rc1007404398@nixpkgs.nixlore.dev>
In-Reply-To: <197800.patch.1c8d7fcedc71@nixpkgs.nixlore.dev>
References: <197800@nixpkgs.nixlore.dev> <197800.patch.1c8d7fcedc71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197800#discussion_r1007404398
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -355,6 +355,7 @@ in
>        pipewire = 323;
>        rstudio-server = 324;
>        localtimed = 325;
> +      opensearch = 326;

Don't assign static ids unless required. Source: https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md
