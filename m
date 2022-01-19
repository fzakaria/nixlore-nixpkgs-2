From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pdfstudioviewer: init at 2021.1.2
Date: Wed, 19 Jan 2022 04:18:13 +0000
Message-ID: <155146.rc787337665@nixpkgs.nixlore.dev>
In-Reply-To: <155146.rc786334844@nixpkgs.nixlore.dev>
References: <155146@nixpkgs.nixlore.dev> <155146.rc786334844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155146#discussion_r787337665
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudioviewer/default.nix b/pkgs/applications/misc/pdfstudioviewer/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    autoPatchelfHook
> +    makeWrapper
> +    dpkg
> +    copyDesktopItems
> +    jdk11 # only for unpacking .jar.pack files
> +  ];
> +
> +  desktopItems = [(makeDesktopItem {

Fixed
