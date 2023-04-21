From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-ls: init at 0.0.3
Date: Fri, 21 Apr 2023 12:23:41 +0000
Message-ID: <227150.rc1173705497@nixpkgs.nixlore.dev>
In-Reply-To: <227150.patch.3ba00f021aeb@nixpkgs.nixlore.dev>
References: <227150@nixpkgs.nixlore.dev> <227150.patch.3ba00f021aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227150#discussion_r1173705497
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1554,6 +1554,8 @@ with pkgs;
>  
>    headset-charge-indicator = callPackage ../tools/audio/headset-charge-indicator { };
>  
> +  helm-ls = callPackage ../development/tools/language-servers/helm-ls { };

There is a language servers section around line 17300.
