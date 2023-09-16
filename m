From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: init at 0.4.4
Date: Sat, 16 Sep 2023 08:05:08 +0000
Message-ID: <253578.rc1327923981@nixpkgs.nixlore.dev>
In-Reply-To: <253578.rc1317275846@nixpkgs.nixlore.dev>
References: <253578@nixpkgs.nixlore.dev> <253578.rc1317275846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253578#discussion_r1327923981
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/normcap/default.nix b/pkgs/applications/graphics/normcap/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    # Test
> +    toml
> +    pytest-qt
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's|PySide6-Essentials = "6.5.1"||' pyproject.toml

I tried in the last push, can you check that it's correct?
