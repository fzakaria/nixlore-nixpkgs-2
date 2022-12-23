From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: add system.nixos.distroName and system.nixos.distroId options
Date: Fri, 23 Dec 2022 17:45:18 +0000
Message-ID: <206655.rc1056521013@nixpkgs.nixlore.dev>
In-Reply-To: <206655.rc1055010695@nixpkgs.nixlore.dev>
References: <206655@nixpkgs.nixlore.dev> <206655.rc1055010695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206655#discussion_r1056521013
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -16,13 +16,13 @@ let
> [...]
>      VERSION_CODENAME = toLower cfg.codeName;
>      VERSION_ID = cfg.release;
>      BUILD_ID = cfg.version;
> -    PRETTY_NAME = "NixOS ${cfg.release} (${cfg.codeName})";
> +    PRETTY_NAME = "${cfg.distroName} ${cfg.release} (${cfg.codeName})";
>      LOGO = "nix-snowflake";
>      HOME_URL = "https://nixos.org/";
>      DOCUMENTATION_URL = "https://nixos.org/learn.html";

I agree
