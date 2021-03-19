From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Fri, 19 Mar 2021 10:00:56 +0000
Message-ID: <116826.rc597546114@nixpkgs.nixlore.dev>
In-Reply-To: <116826.patch.29072962edec@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.patch.29072962edec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r597546114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsidplayfp/default.nix b/pkgs/development/libraries/libsidplayfp/default.nix
> @@ -1,7 +1,12 @@
> [...]
> +, autoreconfHook
>  , pkg-config
> +, perl
> +, xa
> +, libgcrypt
> +, libexsid
>  , docSupport ? true
>  , doxygen ? null

? null can be removed.
