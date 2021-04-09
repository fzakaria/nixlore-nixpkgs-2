From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse-cli: init at 0.3.7
Date: Fri, 09 Apr 2021 00:00:09 +0000
Message-ID: <118862.rc610214781@nixpkgs.nixlore.dev>
In-Reply-To: <118862.patch.300c240afaf3@nixpkgs.nixlore.dev>
References: <118862@nixpkgs.nixlore.dev> <118862.patch.300c240afaf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118862#discussion_r610214781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1396,6 +1396,8 @@ in {
>  
>    clickhouse-cityhash = callPackage ../development/python-modules/clickhouse-cityhash {};
>  
> +  clickhouse-cli = callPackage ../development/python-modules/clickhouse-cli {};

```suggestion
  clickhouse-cli = callPackage ../development/python-modules/clickhouse-cli { };
```
