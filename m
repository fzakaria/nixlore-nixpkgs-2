From: "tc-kaluza" <tc-kaluza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insulator2: init at 2.12.2
Date: Tue, 26 Sep 2023 07:03:45 +0000
Message-ID: <256675.rc1336718339@nixpkgs.nixlore.dev>
In-Reply-To: <256675.rc1336176740@nixpkgs.nixlore.dev>
References: <256675@nixpkgs.nixlore.dev> <256675.rc1336176740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256675#discussion_r1336718339
X-GitHub-Login: tc-kaluza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/insulator2/default.nix b/pkgs/applications/misc/insulator2/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    freetype
> +    libsoup
> +    gtk3
> +    webkitgtk
> +  ];
> +
> +  meta = with lib; {
> +    description = "A client UI to inspect Kafka topics, consume, produce and much more.";

Oops, I completely missed this. It feels like these kind of small issues should be caught by the `ci` step 🤔 Might be an opportunity for another contribution 😆
