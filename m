From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Sun, 07 Nov 2021 22:35:28 +0000
Message-ID: <143525.rc744327244@nixpkgs.nixlore.dev>
In-Reply-To: <143525.rc739290436@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.rc739290436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r744327244
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix
> @@ -36,6 +36,8 @@ in buildPythonPackage {
>      pytorch-bin
>    ];
>  
> +  dontStrip = true;

In that case, could you add a short comment to that effect in both locations?
