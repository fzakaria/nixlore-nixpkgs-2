From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add various nodePackages
Date: Mon, 26 Jul 2021 15:04:59 +0000
Message-ID: <131062.rc676691417@nixpkgs.nixlore.dev>
In-Reply-To: <131062.patch.578738f674b8@nixpkgs.nixlore.dev>
References: <131062@nixpkgs.nixlore.dev> <131062.patch.578738f674b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131062#discussion_r676691417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -1,10 +1,15 @@
>  [
>    "@angular/cli"
> +, "@angular/language-server"
>  , "@antora/cli"
>  , "@antora/site-generator-default"
>  , "@bitwarden/cli"
> +, "@elm-tooling/elm-language-server"

dupe with https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/elm/packages/node-packages.json
