From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Wed, 18 Oct 2023 20:40:48 +0000
Message-ID: <228099.rc1364511767@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.9ef74b5fc467@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.9ef74b5fc467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1364511767
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1508,6 +1508,8 @@ with pkgs;
>  
>    font-v = with python3Packages; toPythonApplication font-v;
>  
> +  fontbakery = with python3Packages; toPythonApplication fontbakery;

Is this package supposed to be available as a python module as well?
