From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Wed, 19 Aug 2020 18:50:18 +0000
Message-ID: <95098.rc473248921@nixpkgs.nixlore.dev>
In-Reply-To: <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r473248921
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-subtitles/default.nix b/pkgs/applications/video/gnome-subtitles/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    intltool
> +    itstool
> +    pkg-config
> +    yelp-tools
> +  ];
> +
> +  buildInputs = [
> +    enchant1

Enchant 1 has been unmaintained for a long time. Cannot it use Enchant 2?
