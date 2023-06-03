From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbouncer: 1.19.0 -> 1.19.1
Date: Sat, 03 Jun 2023 22:01:00 +0000
Message-ID: <235521.rc1215870664@nixpkgs.nixlore.dev>
In-Reply-To: <235521.patch.cc0171f7b6cd@nixpkgs.nixlore.dev>
References: <235521@nixpkgs.nixlore.dev> <235521.patch.cc0171f7b6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235521#discussion_r1215870664
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/pgbouncer/default.nix b/pkgs/servers/sql/pgbouncer/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "pgbouncer";
> -  version = "1.19.0";
> +  version = "1.19.1";
>  
>    src = fetchurl {
>      url = "https://www.pgbouncer.org/downloads/files/${version}/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-rwsF6X0OH9mtRf4A6m0qk0xjB19n9+LM7yylnj2M5oI=";
> +    sha256 = "sha256-WMPv+btywYEzso4fA0/Vk1bqdigcZeEnQyyhAcIIo5Q=";

Do you think you could make a last minute change and replace `sha256` with `hash` ?
