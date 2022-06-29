From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binserve: init at 0.2.0
Date: Wed, 29 Jun 2022 08:51:48 +0000
Message-ID: <179364.rc909371254@nixpkgs.nixlore.dev>
In-Reply-To: <179364.patch.96034903256e@nixpkgs.nixlore.dev>
References: <179364@nixpkgs.nixlore.dev> <179364.patch.96034903256e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179364#discussion_r909371254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/binserve/default.nix b/pkgs/servers/binserve/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    longDescription = ''
> +      A fast production-ready static web server with TLS
> +      (HTTPS), routing, hot reloading, caching, templating, and security in a
> +      single-binary you can set up with zero code
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ snapdgn ];
> +    platforms = platforms.unix;

That is the default platform for rust and shouldn't be repeated.
