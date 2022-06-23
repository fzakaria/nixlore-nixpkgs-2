From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koreader: init at 2022.05.1 (built from source)
Date: Thu, 23 Jun 2022 01:45:57 +0000
Message-ID: <178557.rc904446262@nixpkgs.nixlore.dev>
In-Reply-To: <178557.r1016233657@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev> <178557.r1016233657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557#discussion_r904446262
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/src.nix b/pkgs/applications/misc/koreader/src.nix
> @@ -0,0 +1,243 @@
> [...]
> +    '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/koreader/koreader";
> +    description = "An ebook reader supporting PDF, DjVu, EPUB, FB2 and other formats";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ contrun neonfuz amjoseph ];
> +    sourceProvenance = [ ];

Is this necessary? Usually empty lists are a "default value".
