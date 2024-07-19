From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 19 Jul 2024 12:54:51 +0000
Message-ID: <251687.rc1684339006@nixpkgs.nixlore.dev>
In-Reply-To: <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1684339006
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,187 @@
> [...]
> +in {
> +  options.services.cryptpad = {
> +    enable = lib.mkEnableOption "cryptpad";
> +
> +    package = lib.mkPackageOption pkgs "cryptpad" {};
> +
> +    configureNginx = mkOption {
> +      description = mdDoc ''

```suggestion
      description = ''
```

`lib.mdDoc` is deprecated.
