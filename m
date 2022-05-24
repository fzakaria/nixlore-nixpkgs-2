From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] curtail: init at 1.3.0
Date: Tue, 24 May 2022 22:40:17 +0000
Message-ID: <173520.rc881029986@nixpkgs.nixlore.dev>
In-Reply-To: <173520@nixpkgs.nixlore.dev>
References: <173520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173520#discussion_r881029986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35371,4 +35371,6 @@ with pkgs;
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
>  
>    mictray = callPackage ../tools/audio/mictray { };
> +
> +  curtail = callPackage ../applications/graphics/curtail { };

Please sort this into a fitting category and sort there alphabetically.
