From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emv: init at 1.0.11
Date: Sun, 08 Nov 2020 01:12:30 +0000
Message-ID: <102846.rc519241607@nixpkgs.nixlore.dev>
In-Reply-To: <102846.rc519205732@nixpkgs.nixlore.dev>
References: <102846@nixpkgs.nixlore.dev> <102846.rc519205732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102846#discussion_r519241607
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1896,6 +1896,8 @@ in {
>  
>    emcee = callPackage ../development/python-modules/emcee { };
>  
> +  emv = disabledIf (pythonOlder "3.4") (callPackage ../development/python-modules/emv { });

Done, thanks!
