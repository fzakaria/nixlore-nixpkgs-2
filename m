From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipscan: set alias `angryipscanner` for package
Date: Thu, 31 Aug 2023 13:01:34 +0000
Message-ID: <252555.rc1311594858@nixpkgs.nixlore.dev>
In-Reply-To: <252555.rc1311586282@nixpkgs.nixlore.dev>
References: <252555@nixpkgs.nixlore.dev> <252555.rc1311586282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252555#discussion_r1311594858
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3152,6 +3152,8 @@ with pkgs;
>  
>    angle-grinder = callPackage ../tools/text/angle-grinder { };
>  
> +  angryipscanner = callPackage ../tools/security/ipscan { };

Duh! Thanks, done!
