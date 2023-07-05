From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PHP extension scrypt: init at 2.0.1
Date: Wed, 05 Jul 2023 13:11:44 +0000
Message-ID: <241689.rc1253089759@nixpkgs.nixlore.dev>
In-Reply-To: <241689.r1514486482@nixpkgs.nixlore.dev>
References: <241689@nixpkgs.nixlore.dev> <241689.r1514486482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241689#discussion_r1253089759
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/sqlsrv/default.nix b/pkgs/development/php-packages/sqlsrv/default.nix
> @@ -12,7 +12,7 @@ buildPecl {
>  
>    meta = with lib; {
>      description = "Microsoft Drivers for PHP for SQL Server";
> -    license = licenses.mit;
> +    license = licenses.bsd2;

I guess this wasn't intentional to commit here?
