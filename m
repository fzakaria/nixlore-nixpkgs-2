From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-mimir: 2.0.0 -> 2.1.0
Date: Sun, 29 May 2022 04:22:58 +0000
Message-ID: <175189.rc884208273@nixpkgs.nixlore.dev>
In-Reply-To: <175189.rc884208229@nixpkgs.nixlore.dev>
References: <175189@nixpkgs.nixlore.dev> <175189.rc884208229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175189#discussion_r884208273
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/mimir/default.nix b/pkgs/servers/monitoring/mimir/default.nix
> @@ -1,18 +1,25 @@
> [...]
>    };
>  
>    vendorSha256 = null;
>  
> -  subPackages = [ "cmd/mimir" ];
> +  subPackages = [
> +    "cmd/mimir"
> +    "cmd/mimirtool"

Should we add environment.systemPackages in the module to make sure the user has access to the mimirtool ?
