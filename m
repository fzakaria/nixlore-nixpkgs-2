From: "bezmuth" <bezmuth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mynewt-newtmgr: init at 1.10.0
Date: Sat, 17 Sep 2022 21:49:49 +0000
Message-ID: <191233.rc973632037@nixpkgs.nixlore.dev>
In-Reply-To: <191233.rc973312413@nixpkgs.nixlore.dev>
References: <191233@nixpkgs.nixlore.dev> <191233.rc973312413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191233#discussion_r973632037
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mynewt-newtmgr/default.nix b/pkgs/tools/misc/mynewt-newtmgr/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "mynewt-newtmgr";
> +    rev = "mynewt_${builtins.replaceStrings ["."] ["_"] version}_tag";
> +    sha256 = "sha256-fobaMkYLLK5qclogtClGdOjgTbmuse/72T3APNssYa4=";
> +  };
> +
> +  vendorSha256 = "sha256-+vOZoueoMqlGnopLKc6pCgTmcgI34pxaMNbr6Y+JCfQ=";
> +
> +  doCheck = false;

Apologies this was leftover from development, I'll fix it up now
