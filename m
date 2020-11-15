From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openshot-qt: enable on darwin
Date: Sun, 15 Nov 2020 13:12:03 +0000
Message-ID: <103339.rc523756890@nixpkgs.nixlore.dev>
In-Reply-To: <103339.rc521202102@nixpkgs.nixlore.dev>
References: <103339@nixpkgs.nixlore.dev> <103339.rc521202102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103339#discussion_r523756890
X-GitHub-Login: AndersonTorres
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

@veprbl But there is a FreeBSD port for openshot:

https://www.freshports.org/multimedia/openshot
