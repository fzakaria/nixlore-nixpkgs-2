From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Fri, 13 Oct 2023 06:29:17 +0000
Message-ID: <259068.rc1357819492@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1357279490@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1357279490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1357819492
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -49,14 +49,30 @@ buildPythonPackage {
> [...]
>  
> -  propagatedBuildInputs = [ numpy pillow torch scipy ];
> +  propagatedBuildInputs = [
> +    numpy
> +    pillow
> +    torch
> +    scipy
> +  ];

yeah i say let's prefer to keep the git blame clean
