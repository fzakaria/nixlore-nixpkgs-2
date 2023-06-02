From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please-cli: init at 0.3.0
Date: Fri, 02 Jun 2023 08:43:47 +0000
Message-ID: <234428.rc1214097860@nixpkgs.nixlore.dev>
In-Reply-To: <234428.rc1213289252@nixpkgs.nixlore.dev>
References: <234428@nixpkgs.nixlore.dev> <234428.rc1213289252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234428#discussion_r1214097860
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40728,4 +40728,6 @@ with pkgs;
>    reindeer = callPackage ../development/tools/reindeer { };
>  
>    charasay = callPackage ../tools/misc/charasay { };
> +
> +  please-cli = callPackage ../applications/misc/please-cli { };

![image](https://github.com/NixOS/nixpkgs/assets/252042/3e4c44e9-6a6e-401a-8275-e4a564f40473)

This looks at the right place to me, what's wrong there?
