From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Fri, 12 Aug 2022 05:01:30 +0000
Message-ID: <184511.rc944114524@nixpkgs.nixlore.dev>
In-Reply-To: <184511.patch.33dc705bd578@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.patch.33dc705bd578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r944114524
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +
> +    src = fetchurl {
> +      url = "https://playwright.azureedge.net/builds/driver/${filename}";
> +      sha256 = {
> +        x86_64-linux = "sha256-OcdPLxXFg/WlEPxeCLoQyYmqM/dQN3BFSVeFkTxzYeQ=";
> +        aarch64-linux = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
> +        x86_64-darwin = "sha256-roXTpFyPIhFLsupLW9Fvc4iEkzdG9b8wOOzoSVytxV0=";
> +        aarch64-darwin = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

The update script doesn't fill the hashes in if you run it?
