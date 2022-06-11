From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werf: 1.2.107 -> 1.2.114
Date: Sat, 11 Jun 2022 14:37:06 +0000
Message-ID: <176452.rc895032876@nixpkgs.nixlore.dev>
In-Reply-To: <176452.patch.2a8762a9e5f4@nixpkgs.nixlore.dev>
References: <176452@nixpkgs.nixlore.dev> <176452.patch.2a8762a9e5f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176452#discussion_r895032876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/werf/default.nix b/pkgs/applications/networking/cluster/werf/default.nix
> @@ -3,47 +3,54 @@
> [...]
>      "netgo"
>      "no_devmapper"
>      "osusergo"
>      "static_build"
>    ];
>  
> -  subPackages = [ "cmd/werf" ];
> +  # Tests cannot be run because they don't exist for cmd/werf. We disable this

Please shorten the comment that there are no tests for cmd/werf
