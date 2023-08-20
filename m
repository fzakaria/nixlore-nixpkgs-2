From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgcrypt: 1.1.7 -> 1.1.8
Date: Sun, 20 Aug 2023 10:20:22 +0000
Message-ID: <250292.rc1299351012@nixpkgs.nixlore.dev>
In-Reply-To: <250292.rc1299349085@nixpkgs.nixlore.dev>
References: <250292@nixpkgs.nixlore.dev> <250292.rc1299349085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250292#discussion_r1299351012
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/imgcrypt/default.nix b/pkgs/applications/virtualization/imgcrypt/default.nix
> @@ -2,20 +2,21 @@
> [...]
>      owner = "containerd";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-VGP63tGyYD/AtjEZD1uo8A2I/4Di7bfLeeaNat+coI4=";
> +    hash = "sha256-FLqFzEEfgsKcjAevhF6+8mR3zOUjfXyfWwWsxVOcdJU=";
>    };
>  
> +  vendorHash = null;

The dependencies are vendored in the source repo. So it's fine to be `null`.
