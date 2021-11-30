From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Tue, 30 Nov 2021 17:33:28 +0000
Message-ID: <147408.rc759510762@nixpkgs.nixlore.dev>
In-Reply-To: <147408.patch.be6076c8bcee@nixpkgs.nixlore.dev>
References: <147408@nixpkgs.nixlore.dev> <147408.patch.be6076c8bcee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147408#discussion_r759510762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/lms/default.nix b/pkgs/servers/misc/lms/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    # Docs not needed
> +    doxygen = null;
> +    # Graphics libraries not needed
> +    glew = null; libharu = null; pango = null; graphicsmagick = null;
> +    # LMS uses only sqlite
> +    firebird = null; libmysqlclient = null; postgresql = null;
> +    # Qt not used
> +    qt48Full = null;

This is really hacky and ``? null`` should be avoided as much as possible. Can we do this different?
