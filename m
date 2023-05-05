From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Fri, 05 May 2023 11:57:55 +0000
Message-ID: <227753.rc1186007323@nixpkgs.nixlore.dev>
In-Reply-To: <227753.rc1186003478@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev> <227753.rc1186003478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#discussion_r1186007323
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +        "8.3" = "06mi3yr7k1a9icdljzl76xvrw6xqnvwiavgzx2g487s097mycjp4";
> +      };
> +    };
> +  }.${system} or (throw "Unsupported platform for relay: ${system}");
> +in
> +stdenv.mkDerivation {
> +  inherit version;
> +  name = "relay";

I'll use `pname`. But `php-relay`? None of the other php extensions are named with php- prefix.
