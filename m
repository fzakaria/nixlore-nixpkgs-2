From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: add optional `phpSrc` attribute
Date: Mon, 11 Sep 2023 20:19:22 +0000
Message-ID: <254556.rc1322031883@nixpkgs.nixlore.dev>
In-Reply-To: <254556.patch.e0699b8e46ae@nixpkgs.nixlore.dev>
References: <254556@nixpkgs.nixlore.dev> <254556.patch.e0699b8e46ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254556#discussion_r1322031883
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -278,6 +285,10 @@ let
>                substituteInPlace configure --replace "-lstdc++" "-lc++"
>              '';
>  
> +          preInstall = ''
> +            cp -f ${pearInstallPhar} ./pear/install-pear-nozlib.phar

How is this change relevant?
