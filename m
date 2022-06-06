From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: init at 5.0.14
Date: Mon, 06 Jun 2022 22:25:58 +0000
Message-ID: <176331.rc890616151@nixpkgs.nixlore.dev>
In-Reply-To: <176331.rc890455875@nixpkgs.nixlore.dev>
References: <176331@nixpkgs.nixlore.dev> <176331.rc890455875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176331#discussion_r890616151
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anime-downloader/default.nix b/pkgs/applications/video/anime-downloader/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pyqt5
> +    requests
> +    requests-cache
> +    selenium
> +    tabulate
> +  ];
> +
> +  doCheck = false;

Seems like a common problem: https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/applications/misc/openlp/lib.nix#L20-L23
