From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Mon, 18 Oct 2021 12:32:31 +0000
Message-ID: <136233.rc730873343@nixpkgs.nixlore.dev>
In-Reply-To: <136233.rc730497504@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.rc730497504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r730873343
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/owncast.nix b/nixos/tests/owncast.nix
> @@ -0,0 +1,21 @@
> +{ system ? builtins.currentSystem, config ? { }
> +, pkgs ? import ../.. { inherit system config; } }:
> +
> +with import (nixpkgs + "/nixos/lib/testing-python.nix") { inherit system; };

Sorry for the hassle @alyssais. I guess I wasn't paying as close attention as I should have :disappointed: Thanks for taking on the fix.
