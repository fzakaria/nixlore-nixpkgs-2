From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: replace deprecated variables
Date: Fri, 04 Jun 2021 21:27:54 +0000
Message-ID: <123834.rc645865506@nixpkgs.nixlore.dev>
In-Reply-To: <123834.rc637166877@nixpkgs.nixlore.dev>
References: <123834@nixpkgs.nixlore.dev> <123834.rc637166877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123834#discussion_r645865506
X-GitHub-Login: bachp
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

Update the MR to use `rootCredentialsFile`
