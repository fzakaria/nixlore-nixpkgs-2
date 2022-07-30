From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] showmethekey: init at 1.7.3
Date: Sat, 30 Jul 2022 03:35:36 +0000
Message-ID: <183559.rc933725025@nixpkgs.nixlore.dev>
In-Reply-To: <183559.rc933399765@nixpkgs.nixlore.dev>
References: <183559@nixpkgs.nixlore.dev> <183559.rc933399765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183559#discussion_r933725025
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/showmethekey/default.nix b/pkgs/applications/video/showmethekey/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sha256 = "sha256-hq4X4dG25YauMjsNXC6Flco9pEpVj3EM2JiFWbRrPaA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    glib
> +    meson
> +    ninja
> +    cmake

Thanks, also polkit is unnecessary, both removed.
