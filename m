From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: replace deprecated variables
Date: Fri, 21 May 2021 19:18:30 +0000
Message-ID: <123834.rc637166877@nixpkgs.nixlore.dev>
In-Reply-To: <123834.patch.b1b9e003dcc4@nixpkgs.nixlore.dev>
References: <123834@nixpkgs.nixlore.dev> <123834.patch.b1b9e003dcc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123834#discussion_r637166877
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -29,23 +35,18 @@ in
> [...]
> -        <literal>configDir</literal> directory.
> +        The access key for the root user.
>        '';
>      };
> 
> -    secretKey = mkOption {
> -      default = "";
> +    rootPassword = mkOption {

Can we kick this PR up a notch and remove secrets from the nix store?
