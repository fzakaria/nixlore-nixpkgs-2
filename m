From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digitemp: init at 3.7.2
Date: Sun, 21 Mar 2021 23:20:49 +0000
Message-ID: <117151.rc598355029@nixpkgs.nixlore.dev>
In-Reply-To: <117151.patch.0806919713a6@nixpkgs.nixlore.dev>
References: <117151@nixpkgs.nixlore.dev> <117151.patch.0806919713a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117151#discussion_r598355029
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/digitemp/default.nix b/pkgs/tools/misc/digitemp/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      The output format can be customized and all settings are stored in a
> +      configuration file (.digitemprc) in the current directory. DigiTemp can
> +      repeatedly read the sensors and output to stdout and/or to a logfile.
> +    '';
> +    homepage = "https://www.digitemp.com";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ zseri ];
> +    platforms = platforms.all;

I wasn't able to figure out a fitting `meta.platforms` list... it supports: at least Linux on x86 (32bit and 64bit, marked as stable in Gentoo), cygwin (last version with support for that), BSD, Darwin, AIX, ..., almost everything which has or can emulate device files... so that excludes Javascript.
