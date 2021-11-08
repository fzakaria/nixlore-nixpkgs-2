From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Mon, 08 Nov 2021 07:35:12 +0000
Message-ID: <143525.rc744464108@nixpkgs.nixlore.dev>
In-Reply-To: <143525.rc739290436@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.rc739290436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r744464108
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix
> @@ -36,6 +36,8 @@ in buildPythonPackage {
>      pytorch-bin
>    ];
>  
> +  dontStrip = true;

Sure!
