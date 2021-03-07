From: "leonardp" <leonardp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phppgadmin: init at 7.13.0; nixos/phppgadmin: added phppgadmin module using php-fpm and nginx
Date: Sun, 07 Mar 2021 20:09:15 +0000
Message-ID: <115328.rc589081137@nixpkgs.nixlore.dev>
In-Reply-To: <115328.rc589063192@nixpkgs.nixlore.dev>
References: <115328@nixpkgs.nixlore.dev> <115328.rc589063192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115328#discussion_r589081137
X-GitHub-Login: leonardp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/phppgadmin/default.nix b/pkgs/servers/web-apps/phppgadmin/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  meta = with lib; {
> +    description = "Administration utility for PostgreSQL";
> +    longDescription = ''
> +      phpPgAdmin is a fully functional web-based administration utility for a PostgreSQL database server.
> +      It handles all the basic functionality as well as some advanced features such as triggers, views, and functions (stored procs).
> +    '';
> +    homepage = https://github.com/phppgadmin/phppgadmin;
> +    license = licenses.gpl2;

it's gpl2Plus. thanks for spotting that.
