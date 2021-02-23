From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Tue, 23 Feb 2021 19:54:18 +0000
Message-ID: <113994.rc581344176@nixpkgs.nixlore.dev>
In-Reply-To: <113994.rc581262864@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.rc581262864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r581344176
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
> @@ -0,0 +1,162 @@
> [...]
> +
> +      dataDir = mkOption {
> +        type = types.str;
> +        default = "calibre-web";
> +        description = ''
> +          The directory below <filename>/var/lib</filename> where Calibre-Web stores its data.
> +        '';
> +      };

One can argue that it's easy to make a bind mount if necessary.
