From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Mon, 06 Jul 2020 18:29:09 +0000
Message-ID: <91504.rc450405533@nixpkgs.nixlore.dev>
In-Reply-To: <91504.rc450389873@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev> <91504.rc450389873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#discussion_r450405533
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildInputs = [
> +    evolution-data-server gnome3.evolution
> +    sqlite libgdata
> +    gtk3 webkitgtk
> +  ];
> +
> +  cmakeFlags = [
> +    "-DWITH_MSPACK=OFF"

actually it is better to have mspack on according to https://wiki.gnome.org/Apps/Evolution/Building#Build_evolution-ews
I had it off to get it to work in the first place
