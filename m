From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] streamdeck-ui: init at 2.0.4
Date: Sat, 16 Jul 2022 01:53:20 +0000
Message-ID: <177240.rc922604771@nixpkgs.nixlore.dev>
In-Reply-To: <177240.rc922581498@nixpkgs.nixlore.dev>
References: <177240@nixpkgs.nixlore.dev> <177240.rc922581498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177240#discussion_r922604771
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    python3Packages.hypothesis-auto
> +  ];
> +
> +  checkPhase = ''
> +    xvfb-run pytest tests \
> +      --ignore=tests/test_api.py \
> +      --ignore=tests/test_filter.py \
> +      --ignore=tests/test_stream_deck_monitor.py

Commented in ab80fe4
