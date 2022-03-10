From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminus-cli: init at 3.0.6
Date: Thu, 10 Mar 2022 13:01:22 +0000
Message-ID: <161857.rc823693227@nixpkgs.nixlore.dev>
In-Reply-To: <161857.patch.db80d766bf19@nixpkgs.nixlore.dev>
References: <161857@nixpkgs.nixlore.dev> <161857.patch.db80d766bf19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161857#discussion_r823693227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34757,4 +34757,6 @@ with pkgs;
>    honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
>  
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
> +
> +  terminus-cli = callPackage ../development/php-packages/terminus-cli { };

Please sort this into a fitting category and sort there alphabetically.
