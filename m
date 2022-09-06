From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: 1.7.0 -> 1.7.2
Date: Tue, 06 Sep 2022 23:13:57 +0000
Message-ID: <190046.rc964247951@nixpkgs.nixlore.dev>
In-Reply-To: <190046.rc964191704@nixpkgs.nixlore.dev>
References: <190046@nixpkgs.nixlore.dev> <190046.rc964191704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190046#discussion_r964247951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pympress/default.nix b/pkgs/applications/office/pympress/default.nix
> @@ -6,19 +6,37 @@
> [...]
> +        harfbuzz
> +        gdk-pixbuf
> +        atk
> +      ])}:${lib.makeSearchPathOutput "out"
> +      "lib/girepository-1.0" ([
> +        poppler_gi
> +      ])}"
> +  ];

You are sure we do not need to add the other packages to buildInputs? If yes then please remove them from inputs again.
