From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Fri, 14 Jul 2023 08:05:54 +0000
Message-ID: <242681.rc1263433755@nixpkgs.nixlore.dev>
In-Reply-To: <242681.r1529830196@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.r1529830196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1263433755
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/gi-crystal/default.nix b/pkgs/applications/misc/collision/gi-crystal/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = [ gobject-introspection ];
> +  buildInputs = [ libadwaita ];
> +
> +  doCheck = false;
> +  doInstallCheck = false;
> +
> +  buildPhase = ''

Missing phase hooks.
