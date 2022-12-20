From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update scripts
Date: Tue, 20 Dec 2022 09:58:01 +0000
Message-ID: <206579.rc1053128381@nixpkgs.nixlore.dev>
In-Reply-To: <206579.rc1053119461@nixpkgs.nixlore.dev>
References: <206579@nixpkgs.nixlore.dev> <206579.rc1053119461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206579#discussion_r1053128381
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/mimir/default.nix b/pkgs/servers/monitoring/mimir/default.nix
> @@ -1,13 +1,16 @@
> [...]
> +in
>  buildGoModule rec {
>    pname = "mimir";
> -  version = "2.4.0";
> +  version = pinData.version;
>  
>    src = fetchFromGitHub {
>      rev = "${pname}-${version}";

Reverted for now: https://github.com/NixOS/nixpkgs/pull/206985
