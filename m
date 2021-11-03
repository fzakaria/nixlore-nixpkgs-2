From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxd-image-server: init at 0.0.4
Date: Wed, 03 Nov 2021 12:57:01 +0000
Message-ID: <144174.rc741908949@nixpkgs.nixlore.dev>
In-Reply-To: <144174.patch.e7fd175e979f@nixpkgs.nixlore.dev>
References: <144174@nixpkgs.nixlore.dev> <144174.patch.e7fd175e979f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144174#discussion_r741908949
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lxd-image-server.nix b/nixos/modules/services/networking/lxd-image-server.nix
> @@ -0,0 +1,144 @@
> [...]
> +      group = mkOption {
> +        type = types.str;
> +        description = "Group assigned to the user and the webroot directory.";
> +        default = "nginx";
> +        example = "www-data";
> +      };
> +
> +      extraConfig = mkOption {

```suggestion
      settings = mkOption {
```

[RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) suggests calling this `settings` instead.
