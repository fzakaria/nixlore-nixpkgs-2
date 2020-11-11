From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openshot-qt: enable on darwin
Date: Wed, 11 Nov 2020 15:15:47 +0000
Message-ID: <103339.rc521428610@nixpkgs.nixlore.dev>
In-Reply-To: <103339.rc521202102@nixpkgs.nixlore.dev>
References: <103339@nixpkgs.nixlore.dev> <103339.rc521202102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103339#discussion_r521428610
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
> @@ -47,6 +54,6 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
>      '';
>      license = with licenses; gpl3Plus;
>      maintainers = with maintainers; [ AndersonTorres ];
> -    platforms = with platforms; linux;
> +    platforms = with platforms; darwin ++ linux;

I don't think it will work with BSD sound system.
