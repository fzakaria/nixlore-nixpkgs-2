From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 24 Jul 2023 19:36:54 +0000
Message-ID: <238378.rc1272672823@nixpkgs.nixlore.dev>
In-Reply-To: <238378.rc1272415897@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.rc1272415897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1272672823
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/omorfi/default.nix b/pkgs/development/libraries/omorfi/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +, hfst
> +, hfst-ospell
> +, icu
> +, libvoikko
> +, makeWrapper
> +, pkg-config
> +, python3
> +, python3Packages

@SuperSandro2000 just out of curiosity, is there any reason to prefer `python3.pkgs` over `python3Packages`?
