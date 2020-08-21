From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Fri, 21 Aug 2020 07:17:28 +0000
Message-ID: <95098.rc474459780@nixpkgs.nixlore.dev>
In-Reply-To: <95098.rc473248921@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.rc473248921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r474459780
X-GitHub-Login: dasj19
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

It looks like the code in master branch supports enchant2 out-of-the box but the 1.6 branch does not. So I did a substituteInPlace for the library name
