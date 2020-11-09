From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at v20201021.1
Date: Mon, 09 Nov 2020 11:03:58 +0000
Message-ID: <101893.rc519724533@nixpkgs.nixlore.dev>
In-Reply-To: <101893.patch.f95be690d278@nixpkgs.nixlore.dev>
References: <101893@nixpkgs.nixlore.dev> <101893.patch.f95be690d278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101893#discussion_r519724533
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/eyewitness/default.nix b/pkgs/tools/security/eyewitness/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    python37Packages.netaddr
> +    python37Packages.selenium
> +    python37Packages.fuzzywuzzy
> +    python37Packages.virtual-display
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/

You already have the `postInstall` hook here, why not add the `preInstall` one as well? ;-)
