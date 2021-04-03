From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Apache HTTPD module - structrured configuration
Date: Sat, 03 Apr 2021 22:31:09 +0000
Message-ID: <118437.rc606717994@nixpkgs.nixlore.dev>
In-Reply-To: <118437.patch.e643bb67fe25@nixpkgs.nixlore.dev>
References: <118437@nixpkgs.nixlore.dev> <118437.patch.e643bb67fe25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118437#discussion_r606717994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd2/default.nix b/nixos/modules/services/web-servers/apache-httpd2/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config =
> +    let
> +      httpdConf = pkgs.writeText "apache.cfg" (configParser cfg.configuration);
> +    in

```suggestion
    in
```
