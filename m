From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvimpager: init at 0.9
Date: Wed, 16 Dec 2020 21:44:53 +0000
Message-ID: <107057.rc544644867@nixpkgs.nixlore.dev>
In-Reply-To: <107057.patch.976a7904454c@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev> <107057.patch.976a7904454c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057#discussion_r544644867
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -0,0 +1,50 @@
> +{ fetchFromGitHub
> +, pkgs
> +# Defaults to false until I find out how to provide /dev/tty inside the
> +# sandbox.
> +, doCheck ? false

It's fine to just set it to `false` for now. Also, declaring it here as parameter is not necessary since `doCheck` can be modified using `overrideAttrs`.
