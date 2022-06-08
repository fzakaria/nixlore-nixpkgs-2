From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: init at 5.0.14
Date: Wed, 08 Jun 2022 01:31:42 +0000
Message-ID: <176331.rc891836621@nixpkgs.nixlore.dev>
In-Reply-To: <176331.rc891823312@nixpkgs.nixlore.dev>
References: <176331@nixpkgs.nixlore.dev> <176331.rc891823312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176331#discussion_r891836621
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anime-downloader/default.nix b/pkgs/applications/video/anime-downloader/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    python3.pkgs.pySmartDL
> +    python3.pkgs.pycryptodome
> +    python3.pkgs.pyqt5
> +    python3.pkgs.requests
> +    python3.pkgs.requests-cache
> +    python3.pkgs.selenium
> +    python3.pkgs.tabulate
> +  ];

I was wondering how to do it like that. Thanks for the review!
