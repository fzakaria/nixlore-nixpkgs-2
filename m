From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Tue, 09 Mar 2021 21:05:42 +0000
Message-ID: <115590.rc590718884@nixpkgs.nixlore.dev>
In-Reply-To: <115590.rc590630828@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.rc590630828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r590718884
X-GitHub-Login: ajs124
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

Could you maybe also add yourself? Or are you not planning on using this, but just fixed it for $reasons.
