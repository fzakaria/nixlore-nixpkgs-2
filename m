From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.qutip: init at 4.5.2
Date: Wed, 11 Nov 2020 08:53:49 +0000
Message-ID: <103412.rc521206626@nixpkgs.nixlore.dev>
In-Reply-To: <103412.patch.9e1b6539b6ea@nixpkgs.nixlore.dev>
References: <103412@nixpkgs.nixlore.dev> <103412.patch.9e1b6539b6ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103412#discussion_r521206626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
> @@ -0,0 +1,65 @@
> +{ stdenv
> +, lib

Only use stdenv and stdenv.lib in all other places.
