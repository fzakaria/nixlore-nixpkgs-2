From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-fonts: init at 0.7.0
Date: Mon, 21 Jun 2021 21:59:33 +0000
Message-ID: <126657.rc655732086@nixpkgs.nixlore.dev>
In-Reply-To: <126657.patch.80565f5b5ed0@nixpkgs.nixlore.dev>
References: <126657@nixpkgs.nixlore.dev> <126657.patch.80565f5b5ed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126657#discussion_r655732086
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/open-fonts/default.nix b/pkgs/data/fonts/open-fonts/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  name = "open-fonts-${version}";
> +
> +  url = "https://github.com/kiwi0fruit/open-fonts/releases/download/${version}/open-fonts.tar.xz";
> +
> +  downloadToTemp = true;
> +
> +  recursiveHash = true;
> +

Why so much whitespaces?
