From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankisyncd: 2.1.0 -> 2.2.0
Date: Wed, 17 Feb 2021 09:56:21 +0000
Message-ID: <111755.rc577473579@nixpkgs.nixlore.dev>
In-Reply-To: <111755.rc569421230@nixpkgs.nixlore.dev>
References: <111755@nixpkgs.nixlore.dev> <111755.rc569421230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111755#discussion_r577473579
X-GitHub-Login: matt-snider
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

Hey @SuperSandro2000 thanks for taking a look. I didn't realize `licenses.agpl3` was deprecated. I had a look at [the license](https://github.com/ankicommunity/anki-sync-server/blob/develop/COPYING) as well as the licenses of other packages with `agpl3Plus` and `agpl3Only`. It isn't clear to me how I can differentiate between them. Any help would be appreciated!
