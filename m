From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome3: enable uresourced
Date: Sun, 21 Feb 2021 15:12:37 +0000
Message-ID: <113913.rc579821192@nixpkgs.nixlore.dev>
In-Reply-To: <113913.patch.a9a58f1059a1@nixpkgs.nixlore.dev>
References: <113913@nixpkgs.nixlore.dev> <113913.patch.a9a58f1059a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113913#discussion_r579821192
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/uresourced.nix b/nixos/modules/services/system/uresourced.nix
> @@ -0,0 +1,37 @@
> [...]
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +        Uresourced, a daemon that dynamically assigns a resource allocation to the active graphical user.
> +        If the user has an active graphical session managed using systemd (e.g. GNOME), then the memory
> +        allocation will be used to protect the sessions core processes (session.slice)";
> +      '';

indent
