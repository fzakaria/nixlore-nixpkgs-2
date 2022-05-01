From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Sun, 01 May 2022 15:27:42 +0000
Message-ID: <170953.rc862489232@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r862489232
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,291 @@
> [...]
> +      type = types.attrsOf types.str;
> +      default = { };
> +      example = { PHOTOPRISM_DEBUG = "true"; };
> +      description = ''
> +        Additional environment variables for the photoprism service.
> +
> +        See <link xlink:href="https://dl.photoprism.app/docker/docker-compose.yml"/>
> +        and <link xlink:href="https://github.com/photoprism/photoprism/blob/develop/internal/config/flags.go">

```suggestion
        and <link xlink:href="https://github.com/photoprism/photoprism/blob/develop/internal/config/flags.go"/>
```
