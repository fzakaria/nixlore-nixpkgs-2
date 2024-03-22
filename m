From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 22 Mar 2024 16:13:05 +0000
Message-ID: <219942.rc1535837239@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1535837239
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/druid/default.nix b/nixos/modules/services/cluster/druid/default.nix
> @@ -0,0 +1,225 @@
> [...]
> +      ])
> +    );
> +in
> +{
> +  options.services.druid = {
> +    package = mkPackageOptionMD pkgs "apache-druid" {
> +      default = [ "druid" ];
> +    };

```suggestion
    package = mkPackageOption pkgs "druid" {};
```
