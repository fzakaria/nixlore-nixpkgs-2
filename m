From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] privatebin: init at 1.5.2; nixos/privatebin: init, nixosTests.privatebin: init, pbincli: init at 0.3.5
Date: Mon, 04 Dec 2023 21:44:06 +0000
Message-ID: <234287.rc1414540937@nixpkgs.nixlore.dev>
In-Reply-To: <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
References: <234287@nixpkgs.nixlore.dev> <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234287#discussion_r1414540937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
> @@ -0,0 +1,278 @@
> [...]
> +        Options for the PrivateBin PHP pool. See the documentation on `php-fpm.conf`
> +        for details on configuration directives.
> +      '';
> +    };
> +
> +    phpPackage = mkOption {
> +      type = types.package;
> +      relatedPackages = [ "php80" "php81" "php82" ];

```suggestion
      relatedPackages = [ "php81" "php82" ];
```

that's EOL
