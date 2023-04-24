From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 1.13.0 -> 1.14.0
Date: Mon, 24 Apr 2023 20:40:11 +0000
Message-ID: <228011.rc1175761582@nixpkgs.nixlore.dev>
In-Reply-To: <228011.patch.7ab531a186a6@nixpkgs.nixlore.dev>
References: <228011@nixpkgs.nixlore.dev> <228011.patch.7ab531a186a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228011#discussion_r1175761582
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -17,19 +17,27 @@
> [...]
> +        version = "4.1.8";
> +        src = oldAttrs.src.override {
> +          inherit version;
> +          hash = "sha256-QyU/S0osOhaUzVLTUXhHJxk0yE29Bgyg6CqfkOVp2rM=";
> +        };
> +
> +        doCheck = false;
> +      });

Any problems with Django 4.2?
