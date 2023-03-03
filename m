From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Fri, 03 Mar 2023 17:09:28 +0000
Message-ID: <180469.rc1124766526@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc1124352520@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc1124352520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1124766526
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/authelia.nix b/nixos/modules/services/web-servers/authelia.nix
> @@ -0,0 +1,181 @@
> [...]
> +        type = types.path;
> +        default = null;
> +        description = ''
> +          Path to your storage encryption key.
> +        '';
> +      };
> +
> +      settings = mkOption {

interesting. yeah at least you can provide authelia multiple config files (added a `settingsFiles` array)
just finishing up some bits
