From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 98.0.4758.102 -> 99.0.4844.51
Date: Sat, 05 Mar 2022 20:37:55 +0000
Message-ID: <162926.rc820145736@nixpkgs.nixlore.dev>
In-Reply-To: <162926.patch.16fbf2653016@nixpkgs.nixlore.dev>
References: <162926@nixpkgs.nixlore.dev> <162926.patch.16fbf2653016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162926#discussion_r820145736
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -266,7 +266,7 @@ let
>        google_api_key = "AIzaSyDGi15Zwl11UNe6Y-5XW_upsfyw31qwZPI";
>  
>        # Optional features:
> -      use_gio = gnomeSupport || chromiumVersionAtLeast "99";
> +      use_gio = true;

(Note: I decided to leave it under "Optional features" for now to avoid rebuilds and will take a look at it later - we can probably drop it now)
