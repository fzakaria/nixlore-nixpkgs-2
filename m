From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix.agent2: init at 5.0.5
Date: Sun, 28 Mar 2021 21:23:59 +0000
Message-ID: <117538.rc602934515@nixpkgs.nixlore.dev>
In-Reply-To: <117538.patch.2d3b983f2e2d@nixpkgs.nixlore.dev>
References: <117538@nixpkgs.nixlore.dev> <117538.patch.2d3b983f2e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117538#discussion_r602934515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
> @@ -0,0 +1,66 @@
> [...]
> +    src = fetchurl {
> +      url = "https://cdn.zabbix.com/zabbix/sources/stable/${lib.versions.majorMinor version}/zabbix-${version}.tar.gz";
> +      inherit sha256;
> +    };
> +
> +    vendorSha256 = "1kb3lc9jjv0cpzq93k1b9y496i95fcnwhb03j0gwlyqmgsa6yn81";
> +
> +    nativeBuildInputs = [ autoreconfHook pkg-config];

```suggestion
    nativeBuildInputs = [ autoreconfHook pkg-config ];
```
