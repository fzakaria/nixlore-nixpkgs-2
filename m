From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.couchbase: 3.2.2 -> 4.1.4
Date: Mon, 03 Jul 2023 19:13:50 +0000
Message-ID: <240673.rc1251210355@nixpkgs.nixlore.dev>
In-Reply-To: <240673.patch.bb829a542803@nixpkgs.nixlore.dev>
References: <240673@nixpkgs.nixlore.dev> <240673.patch.bb829a542803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240673#discussion_r1251210355
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/couchbase/default.nix b/pkgs/development/php-packages/couchbase/default.nix
> @@ -1,34 +1,37 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
>    ];
>  
> -  meta = with lib; {
> -    changelog = "https://github.com/couchbase/php-couchbase/releases/tag/v${version}";
> +  buildInputs = [ php libcouchbase zlib openssl_1_1 ];

libcouhchbase is no longer used.
