From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: init at 0.8.9
Date: Sun, 14 Aug 2022 20:00:21 +0000
Message-ID: <186669.rc945335881@nixpkgs.nixlore.dev>
In-Reply-To: <186669.patch.c1ba9c9c8bbd@nixpkgs.nixlore.dev>
References: <186669@nixpkgs.nixlore.dev> <186669.patch.c1ba9c9c8bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186669#discussion_r945335881
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sha256 = "sha256-POf/IEP1WRLJ5AMsvH76j97wJcQ2/dT91TyP0x/qnsg=";
> +  };
> +
> +  vendorSha256 = "sha256-KtRQwrCBsOX7Jk9mKdDNOD7zfssADfBXCO1RPZbp5Aw=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  subPackages = [ "client" ];

Maybe we should also package the other executables, especially the UI?
