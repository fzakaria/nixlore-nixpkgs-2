From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: add system.nixos.distroName and system.nixos.distroId options
Date: Thu, 22 Dec 2022 01:58:10 +0000
Message-ID: <206655.rc1055010695@nixpkgs.nixlore.dev>
In-Reply-To: <206655.patch.d3528cdc3dbe@nixpkgs.nixlore.dev>
References: <206655@nixpkgs.nixlore.dev> <206655.patch.d3528cdc3dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206655#discussion_r1055010695
X-GitHub-Login: SuperSandro2000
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

Does links presumable don't apply for other distributions, do they?
