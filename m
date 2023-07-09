From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: init at 1.1.3
Date: Sun, 09 Jul 2023 01:09:56 +0000
Message-ID: <242089.rc1257393472@nixpkgs.nixlore.dev>
In-Reply-To: <242089.rc1256119986@nixpkgs.nixlore.dev>
References: <242089@nixpkgs.nixlore.dev> <242089.rc1256119986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242089#discussion_r1257393472
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4288,6 +4288,8 @@ with pkgs;
>  
>    traefik-certs-dumper = callPackage ../tools/misc/traefik-certs-dumper { };
>  
> +  caffeine = python3Packages.callPackage ../tools/misc/caffeine { };

copy and paste error >_>
