From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wasabibackend: init 1.1.11.1
Date: Thu, 18 Jun 2020 12:54:41 +0000
Message-ID: <90884.rc442203559@nixpkgs.nixlore.dev>
In-Reply-To: <90884.rc442188096@nixpkgs.nixlore.dev>
References: <90884@nixpkgs.nixlore.dev> <90884.rc442188096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90884#discussion_r442203559
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wasabibackend.nix b/nixos/modules/services/networking/wasabibackend.nix
> @@ -0,0 +1,145 @@
> [...]
> +				ip = mkOption {
> +					type = types.str;
> +					default = "127.0.0.1";
> +					description = "IP address for P2P connection to bitcoind.";
> +				};				
> +				port = mkOption {
> +					type = types.port;
> +					default = 18333;

Good idea!
