From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oslo-db: 12.3.1 -> 14.0.0
Date: Sun, 10 Sep 2023 11:26:08 +0000
Message-ID: <253878.rc1320751441@nixpkgs.nixlore.dev>
In-Reply-To: <253878.patch.80dd17641347@nixpkgs.nixlore.dev>
References: <253878@nixpkgs.nixlore.dev> <253878.patch.80dd17641347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253878#discussion_r1320751441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oslo-db/default.nix b/pkgs/development/python-modules/oslo-db/default.nix
> @@ -2,44 +2,48 @@
> [...]
>  
>    nativeBuildInputs = [ pbr ];
>  
>    propagatedBuildInputs = [
>      alembic
> +    debtcollector
>      oslo-config
>      oslo-context

```suggestion
    oslo-i18n
```

https://opendev.org/openstack/oslo.db/src/tag/14.0.0/requirements.txt#L8
