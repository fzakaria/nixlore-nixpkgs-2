From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar: init at unstable-2021-01-12
Date: Sun, 21 Mar 2021 12:04:23 +0000
Message-ID: <91677.rc598268472@nixpkgs.nixlore.dev>
In-Reply-To: <91677.rc598213108@nixpkgs.nixlore.dev>
References: <91677@nixpkgs.nixlore.dev> <91677.rc598213108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91677#discussion_r598268472
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/polar/default.nix b/pkgs/tools/misc/polar/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      and decode raw data files.
> +
> +      Udev rules can be added as:
> +
> +        services.udev.packages = [ pkgs.polar ]
> +    '';
> +    homepage = "https://github.com/cmaion/polar";
> +    license = licenses.gpl3;

The repository isn't explicit about it, but as they only say "License: GPL3", I can only assume that it's GPL3 as they don't explicitly state that later versions should be fine. So, fixed this, thanks. :+1:
