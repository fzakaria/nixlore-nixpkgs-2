From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] php: bump packages
Date: Fri, 23 Dec 2022 23:16:50 +0000
Message-ID: <207092.rc1056685119@nixpkgs.nixlore.dev>
In-Reply-To: <207092.rc1054694854@nixpkgs.nixlore.dev>
References: <207092@nixpkgs.nixlore.dev> <207092.rc1054694854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207092#discussion_r1056685119
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/box/default.nix b/pkgs/development/php-packages/box/default.nix
> @@ -29,5 +29,6 @@ mkDerivation {
>      license = licenses.mit;
>      homepage = "https://github.com/box-project/box";
>      maintainers = with maintainers; [ jtojnar ] ++ teams.php.members;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

@risicle WDYT ?
