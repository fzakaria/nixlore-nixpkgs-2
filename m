From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whalebird: init at 4.3.1
Date: Sun, 25 Oct 2020 22:59:32 +0000
Message-ID: <101689.rc511660975@nixpkgs.nixlore.dev>
In-Reply-To: <101689.patch.c5b405851c32@nixpkgs.nixlore.dev>
References: <101689@nixpkgs.nixlore.dev> <101689.patch.c5b405851c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101689#discussion_r511660975
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whalebird/default.nix b/pkgs/applications/networking/whalebird/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    icon = icon;
> +    desktopName = pname;
> +    genericName = "Whalebird fediverse client";
> +    categories = "Application";
> +  };
> +
> +in appimageTools.wrapType2 rec {
> +  name = "${pname}";

Quotes not needed here.
