From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Mon, 16 Oct 2023 15:25:33 +0000
Message-ID: <255688.rc1360856987@nixpkgs.nixlore.dev>
In-Reply-To: <255688.rc1348868654@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev> <255688.rc1348868654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#discussion_r1360856987
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yunfaavatar/package.nix b/pkgs/by-name/yu/yunfaavatar/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "yunfachi";
> +    repo = "yunfaAvatar";
> +    rev = version;
> +    hash = "sha256-s381fD+Zr4CdeHCz8glvC+0wnDiFzn32/iFSrc5p05U=";
> +  };
> +
> +  strictDeps = true;
> +  buildInputs = [bash imagemagick];

I removed `buildInputs` and did `postInstall`, can you please review?
