From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snallygaster: init at 0.0.9
Date: Wed, 18 Nov 2020 16:58:59 +0000
Message-ID: <104126.rc526250403@nixpkgs.nixlore.dev>
In-Reply-To: <104126.rc525800155@nixpkgs.nixlore.dev>
References: <104126@nixpkgs.nixlore.dev> <104126.rc525800155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104126#discussion_r526250403
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7237,7 +7237,9 @@ in
>  
>    sn0int = callPackage ../tools/security/sn0int { };
>  
> -  snabb = callPackage ../tools/networking/snabb { } ;
> +  snabb = callPackage ../tools/networking/snabb { };
> +
> +  snallygaster = callPackage ../tools/security/snallygaster { };

Drive-by cleanup.
