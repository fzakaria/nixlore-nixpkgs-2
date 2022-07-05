From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wipefreespace: init at 2.5
Date: Tue, 05 Jul 2022 22:03:21 +0000
Message-ID: <180132.rc914240543@nixpkgs.nixlore.dev>
In-Reply-To: <180132.rc913720792@nixpkgs.nixlore.dev>
References: <180132@nixpkgs.nixlore.dev> <180132.rc913720792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180132#discussion_r914240543
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/wipefreespace/default.nix b/pkgs/tools/filesystems/wipefreespace/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    texinfo
> +  ];
> +
> +  meta = with lib; {
> +    description = "A program which will securely wipe the free space";
> +    homepage = "https://wipefreespace.sourceforge.io";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.all;

@OPNA2608 indeed, I never tried to build it on macOS
