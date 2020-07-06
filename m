From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Mon, 06 Jul 2020 17:58:56 +0000
Message-ID: <91504.rc450389873@nixpkgs.nixlore.dev>
In-Reply-To: <91504.patch.150aa2cba3cf@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev> <91504.patch.150aa2cba3cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#discussion_r450389873
X-GitHub-Login: jtojnar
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

Could you add a comment why this is disabled?
