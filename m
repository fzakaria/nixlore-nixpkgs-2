From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digitemp: init at 3.7.2
Date: Mon, 22 Mar 2021 09:16:50 +0000
Message-ID: <117151.rc598540207@nixpkgs.nixlore.dev>
In-Reply-To: <117151.rc598355029@nixpkgs.nixlore.dev>
References: <117151@nixpkgs.nixlore.dev> <117151.rc598355029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117151#discussion_r598540207
X-GitHub-Login: SuperSandro2000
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

setting it to all here is fine.
