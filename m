From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trino-cli: init at 387
Date: Thu, 23 Jun 2022 16:57:06 +0000
Message-ID: <178753.rc905261328@nixpkgs.nixlore.dev>
In-Reply-To: <178753.patch.f66f16c103d7@nixpkgs.nixlore.dev>
References: <178753@nixpkgs.nixlore.dev> <178753.patch.f66f16c103d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178753#discussion_r905261328
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35630,4 +35630,7 @@ with pkgs;
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
>  
>    mictray = callPackage ../tools/audio/mictray { };
> +
> +  trino-cli = callPackage ../development/tools/database/trino-cli { };

Please don't put new entries at the bottom of the file. You can grep for the first couple of letters of trino to see where it should belong. Ideally alphabetically sorted
