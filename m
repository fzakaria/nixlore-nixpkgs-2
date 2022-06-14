From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Tue, 14 Jun 2022 08:18:03 +0000
Message-ID: <167249.rc896518593@nixpkgs.nixlore.dev>
In-Reply-To: <167249.rc895671410@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.rc895671410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r896518593
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    requests
> +    stem
> +    waitress
> +  ];
> +
> +  # Disable tests because they require network connection
> +  doCheck = false;
> +

I think we can ignore the error: https://github.com/benbusby/whoogle-search/commit/72e5a227c83a06117257d63a073e0ac8e50ed30e
