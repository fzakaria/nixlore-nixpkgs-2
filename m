From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fonttools: 4.21.1 -> 4.26.2; psautohint: 2.3.0 -> 2.3.1; afdko: 3.5.1 -> 3.7.1; nototools: 0.2.13 -> 0.2.16
Date: Thu, 28 Oct 2021 19:07:41 +0000
Message-ID: <140650.rc738673979@nixpkgs.nixlore.dev>
In-Reply-To: <140650.rc738571775@nixpkgs.nixlore.dev>
References: <140650@nixpkgs.nixlore.dev> <140650.rc738571775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140650#discussion_r738673979
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/antlr/4.9.nix b/pkgs/development/tools/parsing/antlr/4.9.nix
> @@ -0,0 +1,95 @@
> [...]
> +      postUnpack = ''
> +        export sourceRoot=$sourceRoot/runtime/Cpp
> +      '';
> +
> +      meta = with lib; {
> +        description = "C++ target for ANTLR 4";
> +        homepage = "https://www.antlr.org/";
> +        license = licenses.bsd3;

The antlr packages are already unmaintained in `master`…
