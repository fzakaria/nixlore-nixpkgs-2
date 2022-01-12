From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minecraft-server: package major versions
Date: Wed, 12 Jan 2022 01:35:49 +0000
Message-ID: <150197.rc782647419@nixpkgs.nixlore.dev>
In-Reply-To: <150197.patch.ed372d6901fc@nixpkgs.nixlore.dev>
References: <150197@nixpkgs.nixlore.dev> <150197.patch.ed372d6901fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150197#discussion_r782647419
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30467,7 +30467,25 @@ with pkgs;
> [...]
> +    minecraft-server_1_12
> +    minecraft-server_1_13
> +    minecraft-server_1_14
> +    minecraft-server_1_15
> +    minecraft-server_1_16
> +    minecraft-server_1_17
> +    minecraft-server_1_18
> +    minecraft-server;

[This patch](http://0x0.st/oihC.txt) moves all the specific versions under `minecraft-servers`, which I honestly find a lot cleaner
