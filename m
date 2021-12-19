From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfstudio: init at 2021.1.1
Date: Sun, 19 Dec 2021 20:26:19 +0000
Message-ID: <151287.rc771996691@nixpkgs.nixlore.dev>
In-Reply-To: <151287.patch.edc46983fc2a@nixpkgs.nixlore.dev>
References: <151287@nixpkgs.nixlore.dev> <151287.patch.edc46983fc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151287#discussion_r771996691
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    libgccjit
> +    autoPatchelfHook
> +    makeWrapper
> +    dpkg
> +    copyDesktopItems
> +  ];
> +
> +  desktopItems = lib.singleton (makeDesktopItem {

why is the `singleton` needed here?
