From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Tue, 25 Apr 2023 11:30:47 +0000
Message-ID: <227401.rc1176381050@nixpkgs.nixlore.dev>
In-Reply-To: <227401.rc1176357474@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.rc1176357474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1176381050
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -215,6 +214,39 @@ in {
> [...]
> +            TLS certificates are obtained by modules called "certificate
> +            loaders". Currently only the file loader is supported which reads
> +            certificates from files specifying the options `keyPaths` and
> +            `certPaths`.
> +          '';
> +        };
> +
> +        keyPaths = mkOption {

Is this format or style also used in other modules?
