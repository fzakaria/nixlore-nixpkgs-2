From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkdisplayinfo: init at 0.1
Date: Mon, 23 May 2022 06:32:31 +0000
Message-ID: <173947.rc879067641@nixpkgs.nixlore.dev>
In-Reply-To: <173947.patch.108dea5cdacd@nixpkgs.nixlore.dev>
References: <173947@nixpkgs.nixlore.dev> <173947.patch.108dea5cdacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173947#discussion_r879067641
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vkdisplayinfo/default.nix b/pkgs/tools/graphics/vkdisplayinfo/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "vkdisplayinfo";
> +    rev = "c465a06761c06dc3021f31e0aee8079388db88c5";
> +    hash = "sha256-qvQ56J8yQrvXGBCXxS6oLz0lL6Sc6v7ie2LLxM9831E=";
> +  };
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    cp vkdisplayinfo $out/bin/vkdisplayinfo

I suggest using `install`
