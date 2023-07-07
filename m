From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: init at 1.1.3
Date: Fri, 07 Jul 2023 16:44:25 +0000
Message-ID: <242089.rc1256119986@nixpkgs.nixlore.dev>
In-Reply-To: <242089.patch.51e063780d8f@nixpkgs.nixlore.dev>
References: <242089@nixpkgs.nixlore.dev> <242089.patch.51e063780d8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242089#discussion_r1256119986
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4288,6 +4288,8 @@ with pkgs;
>  
>    traefik-certs-dumper = callPackage ../tools/misc/traefik-certs-dumper { };
>  
> +  caffeine = python3Packages.callPackage ../tools/misc/caffeine { };

Why Python?
