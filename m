From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: 1.7.0 -> 1.7.2
Date: Tue, 06 Sep 2022 21:50:00 +0000
Message-ID: <190046.rc964208129@nixpkgs.nixlore.dev>
In-Reply-To: <190046.rc964191704@nixpkgs.nixlore.dev>
References: <190046@nixpkgs.nixlore.dev> <190046.rc964191704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190046#discussion_r964208129
X-GitHub-Login: Minion3665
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

Good catch, thank you! Pol is away right now, so I've fixed that. It appears to work fine with your suggested change
