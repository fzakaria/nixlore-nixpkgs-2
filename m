From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxappearance: default to Gtk3
Date: Thu, 04 Jun 2020 01:13:09 +0000
Message-ID: <89420.rc434938039@nixpkgs.nixlore.dev>
In-Reply-To: <89420.rc434882258@nixpkgs.nixlore.dev>
References: <89420@nixpkgs.nixlore.dev> <89420.rc434882258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89420#discussion_r434938039
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxde/core/lxappearance/default.nix b/pkgs/desktops/lxde/core/lxappearance/default.nix
> @@ -1,26 +1,42 @@
> [...]
> +    description = "Lightweight program for configuring the theme and fonts of gtk applications";
>      homepage = "https://lxde.org/";
> -    maintainers = [ stdenv.lib.maintainers.hinton ];
> -    platforms = stdenv.lib.platforms.linux;
> -    license = stdenv.lib.licenses.gpl2;
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = with  maintainers; [ hinton romildo ];

Fixed. There were some minor manual editions that was not mentioned in the commit message.
