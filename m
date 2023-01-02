From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidb: init at 6.5.0
Date: Mon, 02 Jan 2023 11:39:23 +0000
Message-ID: <208230.rc1059982321@nixpkgs.nixlore.dev>
In-Reply-To: <208230.patch.93aa5b07fcbe@nixpkgs.nixlore.dev>
References: <208230@nixpkgs.nixlore.dev> <208230.patch.93aa5b07fcbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208230#discussion_r1059982321
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tidb/default.nix b/pkgs/servers/tidb/default.nix
> @@ -23,7 +23,7 @@ buildGoModule rec {
>    subPackages = [ "tidb-server" ];
>  
>    meta = with lib; {
> -    description = "TiDB is an open-source, cloud-native, distributed, MySQL-Compatible database for elastic scale and real-time analytics";
> +    description = "An open-source, cloud-native, distributed, MySQL-Compatible database for elastic scale and real-time analytics";

Squash the commits into one.
