From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nengo-gui: init at 0.4.8
Date: Sat, 17 Jul 2021 19:23:53 +0000
Message-ID: <130015.rc671734267@nixpkgs.nixlore.dev>
In-Reply-To: <130015.rc669129573@nixpkgs.nixlore.dev>
References: <130015@nixpkgs.nixlore.dev> <130015.rc669129573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130015#discussion_r671734267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4726,6 +4726,8 @@ in {
>  
>    ndtypes = callPackage ../development/python-modules/ndtypes { };
>  
> +  nengo-gui = callPackage ../development/python-modules/nengo-gui { };

> applications/science/machine-learning

that would work for me.
