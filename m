From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Tue, 23 Feb 2021 18:00:37 +0000
Message-ID: <113994.rc581262864@nixpkgs.nixlore.dev>
In-Reply-To: <113994.patch.58ce51ed06ee@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.patch.58ce51ed06ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r581262864
X-GitHub-Login: ambroisie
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

Shouldn't the full path be configurable? Not that I would ever use anything outside of `/var/lib` anyway, but other modules allow for an arbitrary path in this case (e.g: `sonarr`).
