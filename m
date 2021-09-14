From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torchvision-bin: 0.9.1 -> 0.10.0
Date: Tue, 14 Sep 2021 15:51:34 +0000
Message-ID: <135874.rc708410212@nixpkgs.nixlore.dev>
In-Reply-To: <135874.rc708201468@nixpkgs.nixlore.dev>
References: <135874@nixpkgs.nixlore.dev> <135874.rc708201468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135874#discussion_r708410212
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

I can revert it, but it doesn't make sense to add `version` to `import ./binary-hashes.nix version`.
