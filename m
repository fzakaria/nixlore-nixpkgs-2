From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ausweisapp: init module with firewall option
Date: Fri, 15 Oct 2021 20:08:47 +0000
Message-ID: <136726.rc730088615@nixpkgs.nixlore.dev>
In-Reply-To: <136726.rc726085724@nixpkgs.nixlore.dev>
References: <136726@nixpkgs.nixlore.dev> <136726.rc726085724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136726#discussion_r730088615
X-GitHub-Login: wamserma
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

Agreed.
