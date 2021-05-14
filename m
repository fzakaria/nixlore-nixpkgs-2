From: "trobert" <trobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduktor: init at 2.15.1
Date: Fri, 14 May 2021 19:39:06 +0000
Message-ID: <107642.rc632756049@nixpkgs.nixlore.dev>
In-Reply-To: <107642.rc615840290@nixpkgs.nixlore.dev>
References: <107642@nixpkgs.nixlore.dev> <107642.rc615840290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107642#discussion_r632756049
X-GitHub-Login: trobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/conduktor/default.nix b/pkgs/applications/misc/conduktor/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      Conduktor is a GUI over the Kafka ecosystem, to make the development
> +      and management of Apache Kafka clusters as easy as possible.
> +    '';
> +    homepage = https://www.conduktor.io/;
> +    changelog = "https://www.conduktor.io/changelog/#${version}";
> +    license = stdenv.lib.licenses.unfree;
> +    maintainers = with maintainers; [ trobert ];
> +    platforms = platforms.linux ++ platforms.darwin;

the zip is not compatible with darwin (it's a specific .pkg binary) so I'll drop darwin for now, as I don't have a mac to test.
