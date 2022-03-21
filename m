From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpwquality: 1.4.2 -> 1.4.4
Date: Mon, 21 Mar 2022 09:13:59 +0000
Message-ID: <161652.rc830886798@nixpkgs.nixlore.dev>
In-Reply-To: <161652.patch.4a2da4208aec@nixpkgs.nixlore.dev>
References: <161652@nixpkgs.nixlore.dev> <161652.patch.4a2da4208aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161652#discussion_r830886798
X-GitHub-Login: jtojnar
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

At a glance it looks like it is dual-licensed under `BSD-3-Clause OR GPL-2.0-or-later`. Since Nixpkgs cannot currently express that, I would go with the less restrictive licence of the pair.
