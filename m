From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solanum: init
Date: Fri, 21 May 2021 13:18:09 +0000
Message-ID: <123828.rc636911256@nixpkgs.nixlore.dev>
In-Reply-To: <123828.rc636845683@nixpkgs.nixlore.dev>
References: <123828@nixpkgs.nixlore.dev> <123828.rc636845683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123828#discussion_r636911256
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/solanum.nix b/nixos/modules/services/networking/solanum.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  options = {
> +
> +    services.solanum = {
> +
> +      enable = mkEnableOption "Solanum IRC daemon";
> +
> +      config = mkOption {

Back when @Infinisil wasn't so busy you probably could have "tricked" him into saying "challenge accepted!"... :wink:
