From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql_jdbc: modernize
Date: Mon, 26 Jul 2021 09:45:52 +0000
Message-ID: <131529.rc676452613@nixpkgs.nixlore.dev>
In-Reply-To: <131529.patch.22239a1c266c@nixpkgs.nixlore.dev>
References: <131529@nixpkgs.nixlore.dev> <131529.patch.22239a1c266c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131529#discussion_r676452613
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mysql/jdbc/default.nix b/pkgs/servers/sql/mysql/jdbc/default.nix
> @@ -1,18 +1,32 @@
> [...]
>  
>    src = fetchurl {
> -    url = "http://dev.mysql.com/get/Downloads/Connector-J/${name}.zip";
> +    url = "http://dev.mysql.com/get/Downloads/Connector-J/mysql-connector-java-${version}.zip";
>      sha256 = "0dfjshrrx0ndfb6xbdpwhn1f1jkw0km57rgpar0ny8ixmgdnlwnm";
>    };
>  
> +  unpackPhase = ''

Doesn't fetchurl unzip automatically?
