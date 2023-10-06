From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Fri, 06 Oct 2023 15:42:57 +0000
Message-ID: <255688.rc1348893507@nixpkgs.nixlore.dev>
In-Reply-To: <255688.rc1348868654@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev> <255688.rc1348868654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#discussion_r1348893507
X-GitHub-Login: K900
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

You can keep `strictDeps` (though whether it's useful given you only have one dependency is debatable), you don't need the `buildInputs`.
