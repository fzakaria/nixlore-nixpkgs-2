From: "pkrzaczkowski-hippo" <pkrzaczkowski-hippo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.phalcon: init at 5.3.0
Date: Fri, 08 Sep 2023 14:30:57 +0000
Message-ID: <254026.rc1319949206@nixpkgs.nixlore.dev>
In-Reply-To: <254026.rc1319940498@nixpkgs.nixlore.dev>
References: <254026@nixpkgs.nixlore.dev> <254026.rc1319940498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254026#discussion_r1319949206
X-GitHub-Login: pkrzaczkowski-hippo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phalcon/default.nix b/pkgs/development/php-packages/phalcon/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ pcre2 ];
> +
> +  sourceRoot = "${src.name}/build/phalcon";
> +
> +  meta = with lib; {
> +    description =
> +      "Phalcon is a full stack PHP framework offering low resource consumption and high performance.";

@AndersonTorres fixed
