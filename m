From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Mon, 24 Apr 2023 20:46:56 +0000
Message-ID: <227753.rc1175766954@nixpkgs.nixlore.dev>
In-Reply-To: <227753.rc1175757729@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev> <227753.rc1175757729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#discussion_r1175766954
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +          (nameValuePair "libzstd.1.dylib" zstd)
> +          (nameValuePair "liblz4.1.dylib" lz4)
> +        ]);
> +    in
> +    ''
> +      install_name_tool${args} $out/lib/php/extensions/relay.so
> +    ''
> +  else

You can give it a try, for me I couldn't make it work with it
