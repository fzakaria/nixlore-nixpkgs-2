From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijuice: init at 1.7
Date: Thu, 13 Jan 2022 15:21:18 +0000
Message-ID: <154773.rc784060030@nixpkgs.nixlore.dev>
In-Reply-To: <154773.rc783296621@nixpkgs.nixlore.dev>
References: <154773@nixpkgs.nixlore.dev> <154773.rc783296621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154773#discussion_r784060030
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pijuice/default.nix b/pkgs/development/python-modules/pijuice/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  patches = [
> +    ./patch-shebang.diff
> +  ];
> +
> +  PIJUICE_BUILD_BASE = 1;
> +
> +  sourceRoot = "source/Software/Source";

Is there a reason this should be used rather than `sourceRoot`?
