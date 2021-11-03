From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxd-image-server: init at 0.0.4
Date: Wed, 03 Nov 2021 12:57:10 +0000
Message-ID: <144174.rc741909087@nixpkgs.nixlore.dev>
In-Reply-To: <144174.patch.e7fd175e979f@nixpkgs.nixlore.dev>
References: <144174@nixpkgs.nixlore.dev> <144174.patch.e7fd175e979f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144174#discussion_r741909087
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lxd-image-server.nix b/nixos/modules/services/networking/lxd-image-server.nix
> @@ -0,0 +1,144 @@
> [...]
> +      };
> +
> +      extraConfig = mkOption {
> +        type = format.type;
> +        description = ''
> +          Configuration for lxd-image-server
> +
> +          Example see <link xlink:href="https://github.com/Avature/lxd-image-server/blob/master/config.toml"/>

```suggestion
          Configuration for lxd-image-server.

          Example see <link xlink:href="https://github.com/Avature/lxd-image-server/blob/master/config.toml"/>.
```
