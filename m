From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduktor: init at 2.15.1
Date: Mon, 19 Apr 2021 13:18:59 +0000
Message-ID: <107642.rc615840290@nixpkgs.nixlore.dev>
In-Reply-To: <107642.patch.365db22b059d@nixpkgs.nixlore.dev>
References: <107642@nixpkgs.nixlore.dev> <107642.patch.365db22b059d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107642#discussion_r615840290
X-GitHub-Login: roberth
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

Could you make `src` conditional on the platform? Does the linux zip provide support for multiple cpu types?
