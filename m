From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.13.1.41 -> 1.14.1.32
Date: Mon, 08 Nov 2021 12:41:36 +0000
Message-ID: <145066.rc744686780@nixpkgs.nixlore.dev>
In-Reply-To: <145066.patch.de09da6cf0b2@nixpkgs.nixlore.dev>
References: <145066@nixpkgs.nixlore.dev> <145066.patch.de09da6cf0b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145066#discussion_r744686780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -1,18 +1,46 @@
> [...]
>      repo = "synergy-core";
>      rev = "${version}-stable";
>      fetchSubmodules = true;
> -    sha256 = "1phg0szc9g018zxs5wbys4drzq1cdhyzajfg45l6a3fmi6qdi1kw";
> +    sha256 = "123p75rm22vb3prw1igh0yii2y4bvv7r18iykfvmnr41hh4w7z2p";
>    };
>  
>    patches = lib.optional stdenv.isDarwin ./macos_build_fix.patch;

Can we apply this patch unconditionally to prevent bitrot?
