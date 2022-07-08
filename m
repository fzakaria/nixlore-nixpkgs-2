From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf: unbreak on darwin
Date: Fri, 08 Jul 2022 12:27:54 +0000
Message-ID: <180669.rc916768374@nixpkgs.nixlore.dev>
In-Reply-To: <180669.rc916750701@nixpkgs.nixlore.dev>
References: <180669@nixpkgs.nixlore.dev> <180669.rc916750701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180669#discussion_r916768374
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wkhtmltopdf/default.nix b/pkgs/tools/graphics/wkhtmltopdf/default.nix
> @@ -42,6 +48,6 @@ mkDerivation rec {
>      '';
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ jb55 ];
> -    platforms = with platforms; linux;
> +    platforms = with platforms; linux ++ darwin;

Fixed
