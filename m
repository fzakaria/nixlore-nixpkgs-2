From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.24.0 -> 0.24.1
Date: Sat, 22 Jan 2022 03:00:45 +0000
Message-ID: <155523.rc790094989@nixpkgs.nixlore.dev>
In-Reply-To: <155523.patch.7f881b8c63d1@nixpkgs.nixlore.dev>
References: <155523@nixpkgs.nixlore.dev> <155523.patch.7f881b8c63d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155523#discussion_r790094989
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
> @@ -1,34 +1,61 @@
> [...]
> +    libtasn1
> +    libxslt.bin
> +    pkg-config
> +    which
> +  ];
> +
> +  buildInputs = [
> +    gettext

This should be `libintl`, see https://github.com/NixOS/nixpkgs/pull/73341#discussion_r790094932.
