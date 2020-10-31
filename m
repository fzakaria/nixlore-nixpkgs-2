From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add basic phpmyadmin implementation
Date: Sat, 31 Oct 2020 01:04:52 +0000
Message-ID: <100445.rc515437131@nixpkgs.nixlore.dev>
In-Reply-To: <100445.patch.e8b21a8158c4@nixpkgs.nixlore.dev>
References: <100445@nixpkgs.nixlore.dev> <100445.patch.e8b21a8158c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100445#discussion_r515437131
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/phpmyadmin/default.nix b/pkgs/servers/web-apps/phpmyadmin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  ''
> +    mkdir -p $out
> +    cp -r * $out/
> +  '';
> +
> +  meta = {
> +    homepage = https://www.phpmyadmin.net/;
> +    description = "phpMyAdmin is a free and open source administration tool for MySQL and MariaDB";

`description` shouldn't start with the name of the package. See nixpkgs (not NixOS) manual for full details.
