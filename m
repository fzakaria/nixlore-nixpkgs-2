From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpa2common: init at 2.2.14
Date: Sun, 05 Sep 2021 01:48:31 +0000
Message-ID: <134965.rc702350498@nixpkgs.nixlore.dev>
In-Reply-To: <134965.patch.d4e53dacfa76@nixpkgs.nixlore.dev>
References: <134965@nixpkgs.nixlore.dev> <134965.patch.d4e53dacfa76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134965#discussion_r702350498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arpa2common/default.nix b/pkgs/development/libraries/arpa2common/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  # the project uses single argument `printf` throughout the program
> +  hardeningDisable = [ "format" ];
> +
> +  meta = {
> +    description =
> +      "ARPA2 ID and ACL libraries and other core data structures for ARPA2";

This line break is unnecessary.
