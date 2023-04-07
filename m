From: "stefan-bordei" <stefan-bordei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rke2:init at 1.26.3+rke2r1
Date: Fri, 07 Apr 2023 13:55:49 +0000
Message-ID: <224120.rc1160718875@nixpkgs.nixlore.dev>
In-Reply-To: <224120.rc1160351461@nixpkgs.nixlore.dev>
References: <224120@nixpkgs.nixlore.dev> <224120.rc1160351461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224120#discussion_r1160718875
X-GitHub-Login: stefan-bordei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-MC3INsuXV2JmazdXOAAslFlApvql6uOnOkWV8u0diOw=";
> +  };
> +
> +  vendorHash = "sha256-W9Phc1JYa3APAKvI34RWqMy4xfmwgX3BaOh4bQYFEnU=";
> +
> +  subPackages = [ "." ];
> +
> +  ldflags = [ "-s" "-w" "-X=main.VERSION=v${version}" ];

Updated the PR now @lilyinstarlight , checked locally and the version shows correctly.
I knew the version defaults to "dev" so seeing that as the --version output I overlooked it.

Thank you so much for all the help!
