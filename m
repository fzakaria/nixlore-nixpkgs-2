From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Wed, 05 Jul 2023 22:40:08 +0000
Message-ID: <233648.rc1253723498@nixpkgs.nixlore.dev>
In-Reply-To: <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1253723498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -0,0 +1,201 @@
> [...]
> +            port = mkOption {
> +              type = port;
> +              default = 5001;
> +              description = "The HTTP listen port";
> +            };
> +            url_base = mkOption {
> +              type = path;
> +              default = config.services.slskd.nginx.contextPath;

```suggestion
              default = config.services.slskd.nginx.contextPath;
              defaultText = "config.services.slskd.nginx.contextPath";
```
