From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-mimir: 2.0.0 -> 2.1.0
Date: Sun, 29 May 2022 07:47:51 +0000
Message-ID: <175189.rc884227545@nixpkgs.nixlore.dev>
In-Reply-To: <175189.rc884208229@nixpkgs.nixlore.dev>
References: <175189@nixpkgs.nixlore.dev> <175189.rc884208229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175189#discussion_r884227545
X-GitHub-Login: Mic92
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

See https://github.com/NixOS/nixpkgs/pull/175189/commits/373739ea4133e31a4f7963b826fef9d935ec83de
