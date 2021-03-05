From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Fri, 05 Mar 2021 17:17:51 +0000
Message-ID: <113994.rc588490766@nixpkgs.nixlore.dev>
In-Reply-To: <113994.rc587830110@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.rc587830110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r588490766
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
> @@ -0,0 +1,162 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Open ports in the firewall for the server.
> +        '';
> +      };
> +
> +      settings = {

Oh indeed I had not seen the string constructed line 111 was fed to sqlite3. Well in this case I'd suggest renaming the option to something else than settings, just to avoid suggesting this is a RFC42-style settings option.
