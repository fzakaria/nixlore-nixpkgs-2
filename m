From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl_3_1: init at 3.1.3
Date: Tue, 25 Jul 2023 14:56:54 +0000
Message-ID: <244893.rc1273678682@nixpkgs.nixlore.dev>
In-Reply-To: <244893.patch.f5449675faa5@nixpkgs.nixlore.dev>
References: <244893@nixpkgs.nixlore.dev> <244893.patch.f5449675faa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244893#discussion_r1273678682
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -262,4 +262,26 @@ in {
>        license = licenses.asl20;
>      };
>    };
> +
> +  openssl_3_1 = common {
> +    version = "3.1.1";
> +    sha256 = "sha256-s6phM0IzuFK2PdsEjfGBF3wsZZ651DdgCBGPnAjQdnQ=";

Please let's use `hash` if possible
