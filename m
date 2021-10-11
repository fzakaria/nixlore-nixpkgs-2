From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ausweisapp: init module with firewall option
Date: Mon, 11 Oct 2021 12:46:55 +0000
Message-ID: <136726.rc726085724@nixpkgs.nixlore.dev>
In-Reply-To: <136726@nixpkgs.nixlore.dev>
References: <136726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136726#discussion_r726085724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ausweisapp2/default.nix b/pkgs/applications/misc/ausweisapp2/default.nix
> @@ -1,6 +1,16 @@
> [...]
> +#   networking.firewall.allowedUDPPorts = [ 24727 ];
> +# or
> +#   programs.ausweisapp = {
> +#      enable = true;
> +#      withSaC = true;
> +#   };
> +# in your configuration.nix
> +

Please revert that. If there is a module for this we don't need this.
