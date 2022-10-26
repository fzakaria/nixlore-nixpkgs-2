From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundlewrap: init at 4.15.0
Date: Wed, 26 Oct 2022 19:42:53 +0000
Message-ID: <197904.rc1006117657@nixpkgs.nixlore.dev>
In-Reply-To: <197904.patch.64645b2863c4@nixpkgs.nixlore.dev>
References: <197904@nixpkgs.nixlore.dev> <197904.patch.64645b2863c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197904#discussion_r1006117657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1583,6 +1583,8 @@ in {
>  
>    bunch = callPackage ../development/python-modules/bunch { };
>  
> +  bundlewrap = callPackage ../development/python-modules/bundlewrap { };

If this is only a cli tool we do not need or want this entry.
