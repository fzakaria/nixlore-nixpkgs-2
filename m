From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rover: init at 0.1.10
Date: Tue, 09 Nov 2021 21:32:59 +0000
Message-ID: <135778.rc746063253@nixpkgs.nixlore.dev>
In-Reply-To: <135778.rc743687677@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev> <135778.rc743687677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778#discussion_r746063253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +let
> +  # The build fetches this dynamically from https://graphql.api.apollographql.com/api/schema
> +  apolloSchema = builtins.readFile ./schema.graphql;
> +  # The build fetches this from the headers of https://graphql.api.apollographql.com/api/schema
> +  etagId = "a7252784c3d195f1ffec315fb8b1481cfba06c7943fe9020ab8df2aafd4d479e";
> +  inherit (darwin.apple_sdk.frameworks) Security;

https://www.github.com/NixOS/nixpkgs/blob/2e435a34d5bf50cda3883bdb07d6dd03f899b54c/pkgs/top-level/all-packages.nix#L192
