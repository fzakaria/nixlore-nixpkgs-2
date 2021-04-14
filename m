From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timg: init at v1.4.0
Date: Wed, 14 Apr 2021 07:35:53 +0000
Message-ID: <119394.rc613007891@nixpkgs.nixlore.dev>
In-Reply-To: <119394.rc612989474@nixpkgs.nixlore.dev>
References: <119394@nixpkgs.nixlore.dev> <119394.rc612989474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119394#discussion_r613007891
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/timg/default.nix b/pkgs/tools/graphics/timg/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://timg.sh/";
> +    description = "A terminal image and video viewer";
> +    license = licenses.gpl2;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ hzeller ];

Yes, and this needs to be done in a separate commit before a package init that references you.

1. `maintainers: add hzeller`
2. `timg: init at 1.4.0`
