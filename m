From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Type some more options
Date: Tue, 07 Dec 2021 19:31:31 +0000
Message-ID: <149415.rc764302078@nixpkgs.nixlore.dev>
In-Reply-To: <149415.patch.9cdda88bb513@nixpkgs.nixlore.dev>
References: <149415@nixpkgs.nixlore.dev> <149415.patch.9cdda88bb513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149415#discussion_r764302078
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/pcmcia.nix b/nixos/modules/hardware/pcmcia.nix
> @@ -35,6 +35,7 @@ in
>  
>        config = mkOption {
>          default = null;
> +        type = types.path;

default being null maybe `nullOr path` is more appropriate
