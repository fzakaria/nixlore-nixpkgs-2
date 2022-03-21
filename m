From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpwquality: 1.4.2 -> 1.4.4
Date: Mon, 21 Mar 2022 09:16:16 +0000
Message-ID: <161652.rc830888743@nixpkgs.nixlore.dev>
In-Reply-To: <161652.rc830886798@nixpkgs.nixlore.dev>
References: <161652@nixpkgs.nixlore.dev> <161652.rc830886798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161652#discussion_r830888743
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpwquality/default.nix b/pkgs/development/libraries/libpwquality/default.nix
> @@ -1,36 +1,47 @@
> [...]
> +      passwords with good pronounceability. The library supports reading and
> +      parsing of a configuration file.
> +
> +      In the package there are also very simple utilities that use the library
> +      function and PAM module that can be used instead of pam_cracklib. The
> +      module supports all the options of pam_cracklib.
> +    '';
> +    license = licenses.gpl2Plus;

on most of the rust MIT OR Apache 2 we put it in the comments `/* or */` so I'll do it this way

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/misc/lscolors/default.nix#L20
