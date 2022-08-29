From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.inotify: init at 3.0.0
Date: Mon, 29 Aug 2022 17:05:07 +0000
Message-ID: <188630.rc957584715@nixpkgs.nixlore.dev>
In-Reply-To: <188630.patch.51228d186f47@nixpkgs.nixlore.dev>
References: <188630@nixpkgs.nixlore.dev> <188630.patch.51228d186f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188630#discussion_r957584715
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/inotify/default.nix b/pkgs/development/php-packages/inotify/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  version = "3.0.0";
> +  sha256 = "sha256-xxt4ZEwBFVecx5T1jnhEFEF1HXgEC52dGiI9Ppwtcj0=";
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Inotify bindings";

This should probably mention this is a PHP extension.
