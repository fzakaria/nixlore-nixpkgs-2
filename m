From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Sun, 29 May 2022 11:52:14 +0000
Message-ID: <162484.rc884258217@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r884258217
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +      default = "/var/lib/keter";
> +      description = ''Mutable state folder for keter. In here the bundles get extracted,
> +                      logs get written and the app's work folder is set to'';
> +    };
> +    keterPackage = lib.mkOption {
> +      type = lib.types.package;
> +      default = null;
> +      description = ''set the keter package to be used, usually pkgs.haskellPackages.keter'';

```suggestion
      description = ''The keter package to be used, usually <varname>pkgs.haskellPackages.keter</varname>'';
```
