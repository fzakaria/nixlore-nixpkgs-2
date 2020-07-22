From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgrest: 7.0.0 -> 7.0.1
Date: Wed, 22 Jul 2020 14:20:44 +0000
Message-ID: <93632.rc458829067@nixpkgs.nixlore.dev>
In-Reply-To: <93632@nixpkgs.nixlore.dev>
References: <93632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93632#discussion_r458829067
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -1720,7 +1720,7 @@ default-package-overrides:
>    - postgresql-libpq ==0.9.4.2
>    - postgresql-orm ==0.5.1
>    - postgresql-simple ==0.6.2
> -  - postgrest ==7.0.0

This list is package versions from the latest stackage LTS, they are (semi-?)automatically updated.  We don't change them by hand.   I imagine the next version of stackage will bump `postgrest` to 7.0.1, so we can just wait for that.
