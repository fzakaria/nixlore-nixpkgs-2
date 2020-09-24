From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gym: fix dependency constraints
Date: Thu, 24 Sep 2020 16:26:00 +0000
Message-ID: <98591.rc494451437@nixpkgs.nixlore.dev>
In-Reply-To: <98591.rc494436721@nixpkgs.nixlore.dev>
References: <98591@nixpkgs.nixlore.dev> <98591.rc494436721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98591#discussion_r494451437
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gym/default.nix b/pkgs/development/python-modules/gym/default.nix
> @@ -14,8 +14,10 @@ buildPythonPackage rec {
> 
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace "pyglet>=1.2.0,<=1.3.2" "pyglet"
> +      --replace "pyglet>=1.2.0,<=1.3.2" "pyglet" \
> +      --replace "cloudpickle>=1.2.0,<1.4.0" "cloudpickle>=1.2.0,<1.7.0"

Done
