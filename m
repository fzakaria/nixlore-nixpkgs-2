From: "mktip" <mktip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circumflex: init at 2.6
Date: Mon, 17 Oct 2022 09:40:22 +0000
Message-ID: <196149.rc996841540@nixpkgs.nixlore.dev>
In-Reply-To: <196149.rc996830741@nixpkgs.nixlore.dev>
References: <196149@nixpkgs.nixlore.dev> <196149.rc996830741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196149#discussion_r996841540
X-GitHub-Login: mktip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/circumflex/default.nix b/pkgs/applications/networking/circumflex/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = "circumflex";
> +    owner = "bensadeh";
> +    rev = "2.6";
> +    sha256 = "sha256-pcY2PXiOazKAi8mAAbmftXDae01fcUw/u9JPOHQVclI=";
> +  };
> +
> +  subPackage=".";

You are right! I removed it and everything still ran fine. I would assume its the default value?
