From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpserver: init at 0.19.0
Date: Sat, 04 Nov 2023 11:44:03 +0000
Message-ID: <258998.rc1382378234@nixpkgs.nixlore.dev>
In-Reply-To: <258998.r1713749709@nixpkgs.nixlore.dev>
References: <258998@nixpkgs.nixlore.dev> <258998.r1713749709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258998#discussion_r1382378234
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42276,4 +42276,6 @@ with pkgs;
>    ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
>  
>    code-maat = callPackage ../development/tools/code-maat {};
> +
> +  libhttpserver = callPackage ../development/libraries/libhttpserver { };

You can put new packages in pkgs/by-name to avoid merge conflicts.
