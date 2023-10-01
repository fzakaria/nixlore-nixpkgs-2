From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mediafire-dl: init at 2023-09-07
Date: Sun, 01 Oct 2023 23:34:19 +0000
Message-ID: <258468.rc1342202959@nixpkgs.nixlore.dev>
In-Reply-To: <258468.rc1342202147@nixpkgs.nixlore.dev>
References: <258468@nixpkgs.nixlore.dev> <258468.rc1342202147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258468#discussion_r1342202959
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mediafire-dl/default.nix b/pkgs/development/python-modules/mediafire-dl/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "mediafire_dl"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Simple command-line script to download files from mediafire based on gdown";
> +    homepage = "https://github.com/Juvenal-Yescas/mediafire-dl";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ pacien ];

Added and amended!
