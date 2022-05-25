From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routedns: init at 0.1.5
Date: Wed, 25 May 2022 22:23:58 +0000
Message-ID: <174446.rc882161403@nixpkgs.nixlore.dev>
In-Reply-To: <174446.patch.766a7195574d@nixpkgs.nixlore.dev>
References: <174446@nixpkgs.nixlore.dev> <174446.patch.766a7195574d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174446#discussion_r882161403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35388,4 +35388,8 @@ with pkgs;
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
>  
>    mictray = callPackage ../tools/audio/mictray { };
> +
> +  routedns = callPackage ../tools/networking/routedns {

Please sort this into a fitting category and sort there alphabetically.
