From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torchvision-bin: 0.9.1 -> 0.10.0
Date: Tue, 14 Sep 2021 16:02:48 +0000
Message-ID: <135874.rc708420510@nixpkgs.nixlore.dev>
In-Reply-To: <135874.rc708201468@nixpkgs.nixlore.dev>
References: <135874@nixpkgs.nixlore.dev> <135874.rc708201468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135874#discussion_r708420510
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix
> @@ -9,13 +9,13 @@
>  , pillow
>  , python
>  , pytorch-bin
> +, version ? "0.10.0"

@SuperSandro2000 
If we want torchvision-bin to support both lts and the latest, should I make torchvision-lts-bin and pytorch-lts-bin?
