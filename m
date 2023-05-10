From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glasgow: update, fix failing build
Date: Wed, 10 May 2023 22:08:30 +0000
Message-ID: <231177.rc1190435844@nixpkgs.nixlore.dev>
In-Reply-To: <231177.patch.8788d838f1f8@nixpkgs.nixlore.dev>
References: <231177@nixpkgs.nixlore.dev> <231177.patch.8788d838f1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231177#discussion_r1190435844
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/glasgow/default.nix b/pkgs/tools/misc/glasgow/default.nix
> @@ -9,28 +9,31 @@
> [...]
> -    sha256 = "EsQ9ZjalKDQ54JOonra4yPDI56cF5n86y/Rd798cZsU=";
> +    rev = "406e06fae5c85f6f773c9839747513874bc3ec77";
> +    sha256 = "sha256-s4fWpKJj6n2+CIAsD2bjr5K8RhJz1H1sFnjiartNGf0=";
>    };
>  
>    nativeBuildInputs = [ python3.pkgs.setuptools-scm sdcc ];
>  
>    propagatedBuildInputs = with python3.pkgs; [

(alphabetized)
