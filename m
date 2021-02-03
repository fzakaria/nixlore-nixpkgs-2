From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankisyncd: 2.1.0 -> 2.2.0
Date: Wed, 03 Feb 2021 13:42:07 +0000
Message-ID: <111755.rc569421230@nixpkgs.nixlore.dev>
In-Reply-To: <111755.patch.24740ce56896@nixpkgs.nixlore.dev>
References: <111755@nixpkgs.nixlore.dev> <111755.patch.24740ce56896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111755#discussion_r569421230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -60,7 +60,7 @@ python3.pkgs.buildPythonApplication rec {
>    meta = with lib; {
>      description = "Self-hosted Anki sync server";
>      maintainers = with maintainers; [ matt-snider ];
> -    homepage = "https://github.com/tsudoko/anki-sync-server";
> +    homepage = "https://github.com/ankicommunity/anki-sync-server";
>      license = licenses.agpl3;

agpl3Plus or agpl3Only?
