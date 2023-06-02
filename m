From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailctl: init at 0.8.8
Date: Fri, 02 Jun 2023 22:15:26 +0000
Message-ID: <233295.rc1214892393@nixpkgs.nixlore.dev>
In-Reply-To: <233295.rc1214660401@nixpkgs.nixlore.dev>
References: <233295@nixpkgs.nixlore.dev> <233295.rc1214660401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233295#discussion_r1214892393
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mailctl/default.nix b/pkgs/tools/networking/mailctl/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +, text
> +, time
> +, twain
> +, utf8-string
> +, warp
> +, yaml
> +}:
> +mkDerivation rec {

Ok I just got it. Sorry for the confusion. Basically this is not the regular `mkDerivation`, but the one from Haskell realm.

Please ignore my comments then.
