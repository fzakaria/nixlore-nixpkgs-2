From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] md2gemini: init at 1.8.1
Date: Mon, 29 Mar 2021 08:09:31 +0000
Message-ID: <117917.rc603090605@nixpkgs.nixlore.dev>
In-Reply-To: <117917.patch.b6bb9ebd4148@nixpkgs.nixlore.dev>
References: <117917@nixpkgs.nixlore.dev> <117917.patch.b6bb9ebd4148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117917#discussion_r603090605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -668,7 +668,7 @@ in
>  
>    act = callPackage ../development/tools/misc/act { };
>  
> -  actdiag = with python3.pkgs; toPythonApplication actdiag;
> +  actdiag = with python3; toPythonApplication actdiag;

That causes an eval error.
