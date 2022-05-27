From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmrpflash: init at 0.9.16
Date: Fri, 27 May 2022 23:21:58 +0000
Message-ID: <167028.rc884027642@nixpkgs.nixlore.dev>
In-Reply-To: <167028.patch.9d792ec3afb0@nixpkgs.nixlore.dev>
References: <167028@nixpkgs.nixlore.dev> <167028.patch.9d792ec3afb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167028#discussion_r884027642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35389,4 +35389,6 @@ with pkgs;
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
>  
>    mictray = callPackage ../tools/audio/mictray { };
> +
> +  nmrpflash = callPackage ../development/embedded/nmrpflash { };

Please sort this into a fitting category and sort there alphabetically.
