From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-static-sites-client: init at 1.0.021731
Date: Fri, 02 Dec 2022 20:35:26 +0000
Message-ID: <204145.rc1038511877@nixpkgs.nixlore.dev>
In-Reply-To: <204145.rc1038474628@nixpkgs.nixlore.dev>
References: <204145@nixpkgs.nixlore.dev> <204145.rc1038474628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204145#discussion_r1038511877
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-static-sites-client/default.nix b/pkgs/development/tools/azure-static-sites-client/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +, openssl_1_1
> +, zlib
> +, azure-static-sites-client
> +  # "latest", "stable" or "backup"
> +, versionFlavor ? "stable"
> +}:
> +let
> +  icu = icu70;

Removed the statement to use `icu70` directly.
