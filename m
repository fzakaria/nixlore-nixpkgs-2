From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Sun, 17 Oct 2021 23:58:51 +0000
Message-ID: <136233.rc730499219@nixpkgs.nixlore.dev>
In-Reply-To: <136233.rc730497504@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.rc730497504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r730499219
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/owncast.nix b/nixos/tests/owncast.nix
> @@ -0,0 +1,21 @@
> +{ system ? builtins.currentSystem, config ? { }
> +, pkgs ? import ../.. { inherit system config; } }:
> +
> +with import (nixpkgs + "/nixos/lib/testing-python.nix") { inherit system; };

#142041
