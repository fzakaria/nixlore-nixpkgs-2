From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sat, 04 Jun 2022 15:00:49 +0000
Message-ID: <176146.rc889565446@nixpkgs.nixlore.dev>
In-Reply-To: <176146.rc889522384@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev> <176146.rc889522384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#discussion_r889565446
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -135,27 +135,27 @@ in {
> [...]
>                type = types.bool;
>                default = false;
> -              description = ''
> +              description = mdDoc ''
>                  Whether the device should act as an introducer and be allowed
>                  to add folders on this computer.
> -                See <link xlink:href="https://docs.syncthing.net/users/introducer.html"/>.
> +                See [](https://docs.syncthing.net/users/introducer.html).

leaving them as is has not worked in this particular instance, but we'll try the `<>` variant and change it to that if successful. thank you
