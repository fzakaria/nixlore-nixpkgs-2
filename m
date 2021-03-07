From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsviz: init at 0.9.2
Date: Sun, 07 Mar 2021 18:16:43 +0000
Message-ID: <115337.rc589067583@nixpkgs.nixlore.dev>
In-Reply-To: <115337.rc589065505@nixpkgs.nixlore.dev>
References: <115337@nixpkgs.nixlore.dev> <115337.rc589065505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115337#discussion_r589067583
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsviz/default.nix b/pkgs/tools/networking/dnsviz/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    longDescription = ''
> +      DNSViz is a tool suite for analysis and visualization of Domain Name System (DNS) behavior,
> +      including its security extensions (DNSSEC).
> +
> +      This tool suite powers the Web-based analysis available at https://dnsviz.net/
> +    '';
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.all;

removed the platform attribute
