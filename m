From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 06 Mar 2023 18:49:02 +0000
Message-ID: <193679.rc1126883738@nixpkgs.nixlore.dev>
In-Reply-To: <193679.patch.b59ce883fae0@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.patch.b59ce883fae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1126883738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/nwaku.nix b/nixos/modules/services/security/nwaku.nix
> @@ -0,0 +1,318 @@
> [...]
> +              Message store retention policy. Time retention policy: 'time:<seconds>'.
> +              Capacity retention policy: 'capacity:<count>'. Set to 'none' to disable.
> +            '';
> +          };
> +        };
> +
> +        tcpPort = mkOption {
> +          type = types.int;

```suggestion
          type = types.port;
```
