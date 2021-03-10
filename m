From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Wed, 10 Mar 2021 15:25:25 +0000
Message-ID: <115590.rc591617347@nixpkgs.nixlore.dev>
In-Reply-To: <115590.rc590630828@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.rc590630828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r591617347
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iscsi-root.nix b/nixos/tests/iscsi-root.nix
> @@ -0,0 +1,166 @@
> [...]
> +    in
> +      {
> +        name = "iscsi";
> +        meta = {
> +          maintainers = pkgs.lib.teams.deshaw.members
> +          ++ (with pkgs.lib.maintainers; [ ajs124 ]);
> +        };
> +

I've done the work on behalf of the deshaw team, but I personally don't plan on using it, which is why they're in the maintainer list but I'm not.
