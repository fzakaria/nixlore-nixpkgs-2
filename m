From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croodle: init at 0.6.2
Date: Mon, 10 Jul 2023 08:59:09 +0000
Message-ID: <242287.rc1257943170@nixpkgs.nixlore.dev>
In-Reply-To: <242287.patch.8dcb741e56c0@nixpkgs.nixlore.dev>
References: <242287@nixpkgs.nixlore.dev> <242287.patch.8dcb741e56c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242287#discussion_r1257943170
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/croodle/default.nix b/pkgs/servers/web-apps/croodle/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +, debug ? false
> +}:
> +
> +let
> +  configFile = writeText "croodle-config.php" ''
> +    <?php
> +
> +    return array(

Why using the PHP old array notation ? The new array notation has been introduced in PHP 5.4, 11 years ago (01 Mar 2012).
