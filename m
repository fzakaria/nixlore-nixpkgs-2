From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Wed, 03 Mar 2021 18:39:18 +0000
Message-ID: <113994.rc586684032@nixpkgs.nixlore.dev>
In-Reply-To: <113994.patch.58ce51ed06ee@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.patch.58ce51ed06ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r586684032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/calibre-web/default.nix b/pkgs/servers/calibre-web/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    Wand
> +  ];
> +
> +  meta = with lib; {
> +    description = "Web app for browsing, reading and downloading eBooks stored in a Calibre database";
> +    maintainers = with maintainers; [ pborzenkov ];
> +    homepage = "https://github.com/janeczku/calibre-web";
> +    license = licenses.gpl3;

gpl3Only or gpl3Plus?
