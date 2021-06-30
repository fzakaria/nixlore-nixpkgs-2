From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add easystroke to available packages
Date: Wed, 30 Jun 2021 00:31:26 +0000
Message-ID: <128513.rc661049300@nixpkgs.nixlore.dev>
In-Reply-To: <128513.patch.868b3d05b113@nixpkgs.nixlore.dev>
References: <128513@nixpkgs.nixlore.dev> <128513.patch.868b3d05b113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128513#discussion_r661049300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/easystroke/default.nix b/pkgs/applications/misc/easystroke/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    ./dont-ignore-xshape-when-saving.patch
> +    ./add-toggle-option.patch
> +    ./abs.patch
> +  ];
> +  installPhase = ''
> +    mkdir -p $out
> +    make install PREFIX="$out"
> +  '';

Use makeFlags instead.
