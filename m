From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 08 Jul 2022 14:22:02 +0000
Message-ID: <180598.rc916867033@nixpkgs.nixlore.dev>
In-Reply-To: <180598.rc916747994@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.rc916747994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r916867033
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -0,0 +1,99 @@
> [...]
> +      documentation = [ "https://git.sr.ht/~migadu/alps" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +
> +      path = with pkgs; [ coreutils ];
> +
> +      script = ''
> +        exec ${pkgs.alps}/bin/alps \

What exactly? If you're referring to the package, there are overlays for that.
