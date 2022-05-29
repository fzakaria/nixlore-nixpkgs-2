From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Sun, 29 May 2022 11:53:50 +0000
Message-ID: <162484.rc884258416@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r884258416
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +  };
> +  options.services.keter = {
> +    enable = lib.mkEnableOption "Keter";
> +    keterRoot = lib.mkOption {
> +      type = lib.types.str;
> +      default = "/var/lib/keter";
> +      description = ''Mutable state folder for keter. In here the bundles get extracted,
> +                      logs get written and the app's work folder is set to'';

```suggestion
      description = ''Mutable state folder for keter'';
```
