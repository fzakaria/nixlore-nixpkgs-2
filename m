From: "winston0410" <winston0410@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add various nodePackages
Date: Mon, 26 Jul 2021 19:00:12 +0000
Message-ID: <131062.rc676865863@nixpkgs.nixlore.dev>
In-Reply-To: <131062.rc676691417@nixpkgs.nixlore.dev>
References: <131062@nixpkgs.nixlore.dev> <131062.rc676691417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131062#discussion_r676865863
X-GitHub-Login: winston0410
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

Just removed that, and added rustywind and merged with upstream.
