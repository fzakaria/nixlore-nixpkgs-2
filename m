From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] findex: init at 0.7.1
Date: Mon, 30 Jan 2023 13:13:59 +0000
Message-ID: <211336.rc1090611644@nixpkgs.nixlore.dev>
In-Reply-To: <211336.rc1089982657@nixpkgs.nixlore.dev>
References: <211336@nixpkgs.nixlore.dev> <211336.rc1089982657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211336#discussion_r1090611644
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38711,4 +38711,7 @@ with pkgs;
>    resgate = callPackage ../servers/resgate { };
>  
>    oversteer = callPackage ../applications/misc/oversteer { };
> +
> +  findex = callPackage ../applications/misc/findex { };

Just put this line in alphabetical order instead of at the end.
