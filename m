From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fantasia-archive: init at 0.1.10
Date: Wed, 17 May 2023 05:14:56 +0000
Message-ID: <232290.rc1195946917@nixpkgs.nixlore.dev>
In-Reply-To: <232290.rc1195894924@nixpkgs.nixlore.dev>
References: <232290@nixpkgs.nixlore.dev> <232290.rc1195894924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232290#discussion_r1195946917
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/fantasia-archive/default.nix b/pkgs/applications/office/fantasia-archive/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    hash = "sha256-Ls+7wmj2qFoppiHJwt9Uan+9irFvzHxEWjIWrA9Nw2w=";
> +  };
> +  src = "${archive}/Fantasia.Archive-${version}-linux-appImage.AppImage";
> +  appimageContents = appimageTools.extractType2 {
> +    inherit pname src version;
> +  };
> +
> +  description = "100% free, powerful & feature-rich offline worldbuilding tool that runs on your computer!";

Yeah definitely, though I couldn't find any other official sufficiently long descriptions. To be fair, it being run locally is a pretty big distinguishing factor, as the only similar software I know of are all online services (Campfire Blaze, World Anvil).
